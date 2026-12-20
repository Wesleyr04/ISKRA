import "server-only";
import type {
  AdminArtworkRow,
  AdminParticipantRow,
  AdminV4OverviewDTO,
} from "@/domain/types/admin-v4";
import type {
  CityMap,
  Neighborhood,
  ParticipantStatus,
} from "@/domain/types/circulation";
import type { StaffUser } from "@/domain/types/auth";
import { hasRequiredRole } from "@/domain/types/auth";
import {
  adminArtworkPrintSchema,
  adminArtworkStatusSchema,
  adminCreateNeighborhoodSchema,
  adminParticipantStatusSchema,
  adminResetPinSchema,
  adminToggleNeighborhoodSchema,
  adminUpsertCityMapSchema,
} from "@/domain/schemas/admin-v4.schema";
import {
  generateHighEntropyPin,
  hashPinScrypt,
} from "@/lib/circulation/pin";
import { normalizeCanonicalSlug } from "@/lib/circulation/vulgo";
import { getSaoPauloSeasonMonth, isValidSeasonMonth } from "@/lib/dominio/season";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import type { AdminV4Repository } from "@/repositories/contracts/admin-v4.repository";
import { SupabaseAdminV4Repository } from "@/repositories/supabase/supabase-admin-v4.repository";
import { createProductionCirculationService } from "./circulation.service";

export class AdminV4ServiceError extends Error {
  constructor(
    public readonly code: string,
    message: string,
    public readonly status = 400
  ) {
    super(message);
    this.name = "AdminV4ServiceError";
  }
}

export interface MediaPromoter {
  promoteArtworkMedia(params: {
    artworkId: string;
    adminId: string;
    reason?: string | null;
  }): Promise<{ promoted_files: number; already_published: boolean }>;
}

export class AdminV4Service {
  constructor(
    private readonly repo: AdminV4Repository,
    private readonly mediaPromoter: MediaPromoter | null = null
  ) {}

  async getOverview(rawMonth?: string | null): Promise<AdminV4OverviewDTO> {
    const month =
      rawMonth && isValidSeasonMonth(rawMonth)
        ? rawMonth
        : getSaoPauloSeasonMonth();
    return this.repo.getOverview(month);
  }

  /**
   * Altera status editorial da obra: aprovar (`published`), ocultar (`hidden`),
   * restaurar (`published`) ou excluir logicamente (`deleted`).
   * Nunca realiza DELETE físico (preserva integridade histórica de `qr_scans`).
   * Ao publicar obra com mídia ainda privada, promove mídia automaticamente de forma idempotente.
   */
  async updateArtworkStatus(params: {
    staff: StaffUser;
    artworkId: string;
    input: unknown;
  }): Promise<{ artwork: AdminArtworkRow; mediaPromoted: boolean }> {
    const parsed = adminArtworkStatusSchema.safeParse(params.input);
    if (!parsed.success) {
      throw new AdminV4ServiceError(
        "INVALID_PAYLOAD",
        parsed.error.issues[0]?.message ?? "Payload inválido.",
        400
      );
    }

    const { status: nextStatus, reason } = parsed.data;

    // Exclusão lógica é restrita exclusivamente ao papel `admin`
    if (nextStatus === "deleted" && !hasRequiredRole(params.staff.role, ["admin"])) {
      throw new AdminV4ServiceError(
        "FORBIDDEN",
        "Apenas administradores podem excluir obras logicamente.",
        403
      );
    }

    const existing = await this.repo.findAdminArtworkById(params.artworkId);
    if (!existing) {
      throw new AdminV4ServiceError("NOT_FOUND", "Obra não encontrada.", 404);
    }

    let mediaPromoted = false;
    if (nextStatus === "published" && existing.has_private_media && this.mediaPromoter) {
      const promo = await this.mediaPromoter.promoteArtworkMedia({
        artworkId: existing.id,
        adminId: params.staff.id,
        reason: reason ?? `Aprovação/publicação da obra (${existing.status} -> published)`,
      });
      mediaPromoted = promo.promoted_files > 0;
    }

    const updated = await this.repo.updateArtworkStatus(existing.id, nextStatus);
    if (!updated) {
      throw new AdminV4ServiceError("NOT_FOUND", "Obra não encontrada.", 404);
    }

    const action =
      nextStatus === "published"
        ? existing.status === "pending"
          ? "artwork_approved"
          : "artwork_restored"
        : nextStatus === "hidden"
          ? "artwork_hidden"
          : "artwork_soft_deleted";

    await this.repo.recordAuditLog({
      adminId: params.staff.id,
      action,
      entityType: "artwork",
      entityId: existing.id,
      changes: {
        previous_status: existing.status,
        new_status: nextStatus,
        media_promoted: mediaPromoted,
        slug: existing.slug,
      },
      reason: reason ?? null,
    });

    return { artwork: updated, mediaPromoted };
  }

  /**
   * Atualiza configurações comerciais de print (`print_available`, `print_price_cents`, `print_info`).
   * Estritamente restrito a `admin`.
   */
  async updateArtworkPrint(params: {
    staff: StaffUser;
    artworkId: string;
    input: unknown;
  }): Promise<AdminArtworkRow> {
    if (!hasRequiredRole(params.staff.role, ["admin"])) {
      throw new AdminV4ServiceError(
        "FORBIDDEN",
        "Apenas administradores podem gerenciar comercialização de prints.",
        403
      );
    }

    const parsed = adminArtworkPrintSchema.safeParse(params.input);
    if (!parsed.success) {
      throw new AdminV4ServiceError(
        "INVALID_PAYLOAD",
        parsed.error.issues[0]?.message ?? "Dados de print inválidos.",
        400
      );
    }

    const existing = await this.repo.findAdminArtworkById(params.artworkId);
    if (!existing) {
      throw new AdminV4ServiceError("NOT_FOUND", "Obra não encontrada.", 404);
    }

    const updated = await this.repo.updateArtworkPrint({
      artworkId: existing.id,
      printAvailable: parsed.data.print_available,
      printPriceCents: parsed.data.print_price_cents,
      printInfo: parsed.data.print_info ?? null,
    });

    if (!updated) {
      throw new AdminV4ServiceError("NOT_FOUND", "Obra não encontrada.", 404);
    }

    await this.repo.recordAuditLog({
      adminId: params.staff.id,
      action: "artwork_print_updated",
      entityType: "artwork",
      entityId: existing.id,
      changes: {
        previous_print_available: existing.print_available,
        new_print_available: updated.print_available,
        previous_print_price_cents: existing.print_price_cents,
        new_print_price_cents: updated.print_price_cents,
      },
      reason: parsed.data.reason ?? null,
    });

    return updated;
  }

  /**
   * Restringe ou reativa um participante (`active` <-> `restricted`).
   */
  async updateParticipantStatus(params: {
    staff: StaffUser;
    participantId: string;
    input: unknown;
  }): Promise<AdminParticipantRow> {
    if (!hasRequiredRole(params.staff.role, ["admin"])) {
      throw new AdminV4ServiceError(
        "FORBIDDEN",
        "Apenas administradores podem restringir ou reativar participantes.",
        403
      );
    }

    const parsed = adminParticipantStatusSchema.safeParse(params.input);
    if (!parsed.success) {
      throw new AdminV4ServiceError(
        "INVALID_PAYLOAD",
        parsed.error.issues[0]?.message ?? "Payload inválido.",
        400
      );
    }

    const existing = await this.repo.findAdminParticipantById(
      params.participantId
    );
    if (!existing) {
      throw new AdminV4ServiceError(
        "NOT_FOUND",
        "Participante não encontrado.",
        404
      );
    }

    const updated = await this.repo.updateParticipantStatus(
      existing.id,
      parsed.data.status as ParticipantStatus
    );
    if (!updated) {
      throw new AdminV4ServiceError(
        "NOT_FOUND",
        "Participante não encontrado.",
        404
      );
    }

    await this.repo.recordAuditLog({
      adminId: params.staff.id,
      action:
        parsed.data.status === "restricted"
          ? "participant_restricted"
          : "participant_reactivated",
      entityType: "participant",
      entityId: existing.id,
      changes: {
        vulgo_slug: existing.vulgo_slug,
        previous_status: existing.status,
        new_status: parsed.data.status,
      },
      reason: parsed.data.reason,
    });

    return updated;
  }

  /**
   * Recuperação administrativa de PIN:
   * - Gera novo hash `scrypt` seguro e limpa `failed_attempts` / `locked_until`;
   * - Grava auditoria em `admin_audit_logs` SEM jamais registrar o PIN nem o `pin_hash`!
   * - Retorna `generated_pin` uma única vez somente quando `generate_random = true`.
   */
  async resetParticipantPin(params: {
    staff: StaffUser;
    participantId: string;
    input: unknown;
  }): Promise<{
    participant_id: string;
    vulgo: string;
    reset: true;
    generated_pin: string | null;
  }> {
    if (!hasRequiredRole(params.staff.role, ["admin"])) {
      throw new AdminV4ServiceError(
        "FORBIDDEN",
        "Apenas administradores podem redefinir PINs de participantes.",
        403
      );
    }

    const parsed = adminResetPinSchema.safeParse(params.input);
    if (!parsed.success) {
      throw new AdminV4ServiceError(
        "INVALID_PAYLOAD",
        parsed.error.issues[0]?.message ?? "Dados de redefinição de PIN inválidos.",
        400
      );
    }

    const existing = await this.repo.findAdminParticipantById(
      params.participantId
    );
    if (!existing) {
      throw new AdminV4ServiceError(
        "NOT_FOUND",
        "Participante não encontrado.",
        404
      );
    }

    const plainPin = parsed.data.generate_random
      ? generateHighEntropyPin(8)
      : parsed.data.new_pin!;
    const pinHash = await hashPinScrypt(plainPin);

    const updated = await this.repo.resetParticipantPinHash(existing.id, pinHash);
    if (!updated) {
      throw new AdminV4ServiceError(
        "CREDENTIALS_NOT_FOUND",
        "Credenciais do participante não encontradas.",
        404
      );
    }

    // REGRA DE SEGURANÇA (Seção 9.10 e 16.12): NUNCA registrar PIN ou pin_hash nos logs!
    await this.repo.recordAuditLog({
      adminId: params.staff.id,
      action: "participant_pin_reset",
      entityType: "participant",
      entityId: existing.id,
      changes: {
        vulgo_slug: existing.vulgo_slug,
        pin_reset: true,
        lock_cleared: true,
        generated_automatically: parsed.data.generate_random,
      },
      reason: parsed.data.reason,
    });

    return {
      participant_id: existing.id,
      vulgo: existing.vulgo,
      reset: true,
      generated_pin: parsed.data.generate_random ? plainPin : null,
    };
  }

  async createNeighborhood(params: {
    staff: StaffUser;
    input: unknown;
  }): Promise<Neighborhood> {
    if (!hasRequiredRole(params.staff.role, ["admin"])) {
      throw new AdminV4ServiceError(
        "FORBIDDEN",
        "Apenas administradores podem cadastrar bairros.",
        403
      );
    }

    const parsed = adminCreateNeighborhoodSchema.safeParse(params.input);
    if (!parsed.success) {
      throw new AdminV4ServiceError(
        "INVALID_PAYLOAD",
        parsed.error.issues[0]?.message ?? "Dados do bairro inválidos.",
        400
      );
    }

    const citySlug = normalizeCanonicalSlug(parsed.data.city_name);
    const slug = normalizeCanonicalSlug(parsed.data.name);

    if (!citySlug || !slug) {
      throw new AdminV4ServiceError(
        "INVALID_SLUG",
        "Não foi possível normalizar cidade ou bairro.",
        400
      );
    }

    try {
      const created = await this.repo.createNeighborhood({
        stateCode: parsed.data.state_code,
        cityName: parsed.data.city_name,
        citySlug,
        name: parsed.data.name,
        slug,
        svgRegionId: parsed.data.svg_region_id ?? null,
        displayOrder: parsed.data.display_order,
      });

      await this.repo.recordAuditLog({
        adminId: params.staff.id,
        action: "neighborhood_created",
        entityType: "neighborhood",
        entityId: created.id,
        changes: {
          state_code: created.state_code,
          city_slug: created.city_slug,
          slug: created.slug,
          svg_region_id: created.svg_region_id,
        },
        reason: parsed.data.reason ?? null,
      });

      return created;
    } catch (err) {
      if (err instanceof Error && err.message === "NEIGHBORHOOD_CONFLICT") {
        throw new AdminV4ServiceError(
          "NEIGHBORHOOD_CONFLICT",
          "Já existe um bairro com este slug nesta cidade e estado.",
          409
        );
      }
      throw err;
    }
  }

  async toggleNeighborhoodActive(params: {
    staff: StaffUser;
    neighborhoodId: string;
    input: unknown;
  }): Promise<Neighborhood> {
    if (!hasRequiredRole(params.staff.role, ["admin"])) {
      throw new AdminV4ServiceError(
        "FORBIDDEN",
        "Apenas administradores podem ativar ou desativar bairros.",
        403
      );
    }

    const parsed = adminToggleNeighborhoodSchema.safeParse(params.input);
    if (!parsed.success) {
      throw new AdminV4ServiceError(
        "INVALID_PAYLOAD",
        parsed.error.issues[0]?.message ?? "Payload inválido.",
        400
      );
    }

    const existing = await this.repo.findNeighborhoodById(params.neighborhoodId);
    if (!existing) {
      throw new AdminV4ServiceError("NOT_FOUND", "Bairro não encontrado.", 404);
    }

    const updated = await this.repo.toggleNeighborhoodActive(
      existing.id,
      parsed.data.active
    );
    if (!updated) {
      throw new AdminV4ServiceError("NOT_FOUND", "Bairro não encontrado.", 404);
    }

    await this.repo.recordAuditLog({
      adminId: params.staff.id,
      action: parsed.data.active
        ? "neighborhood_activated"
        : "neighborhood_deactivated",
      entityType: "neighborhood",
      entityId: existing.id,
      changes: {
        state_code: existing.state_code,
        city_slug: existing.city_slug,
        slug: existing.slug,
        previous_active: existing.active,
        new_active: updated.active,
      },
      reason: parsed.data.reason ?? null,
    });

    return updated;
  }

  async upsertCityMap(params: {
    staff: StaffUser;
    input: unknown;
  }): Promise<CityMap> {
    if (!hasRequiredRole(params.staff.role, ["admin"])) {
      throw new AdminV4ServiceError(
        "FORBIDDEN",
        "Apenas administradores podem gerenciar mapas municipais (city_maps).",
        403
      );
    }

    const parsed = adminUpsertCityMapSchema.safeParse(params.input);
    if (!parsed.success) {
      throw new AdminV4ServiceError(
        "INVALID_PAYLOAD",
        parsed.error.issues[0]?.message ?? "Dados de city_maps inválidos.",
        400
      );
    }

    const record = await this.repo.upsertCityMap({
      stateCode: parsed.data.state_code,
      cityName: parsed.data.city_name,
      citySlug: parsed.data.city_slug,
      svgAssetPath: parsed.data.svg_asset_path,
      mapActive: parsed.data.map_active,
    });

    await this.repo.recordAuditLog({
      adminId: params.staff.id,
      action: record.map_active ? "city_map_activated" : "city_map_deactivated",
      entityType: "city_map",
      entityId: record.id,
      changes: {
        state_code: record.state_code,
        city_slug: record.city_slug,
        svg_asset_path: record.svg_asset_path,
        map_active: record.map_active,
      },
      reason: parsed.data.reason ?? null,
    });

    return record;
  }
}

export function createProductionAdminV4Service(): AdminV4Service | null {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) return null;
  const repo = new SupabaseAdminV4Repository(adminClient);
  const circulation = createProductionCirculationService();
  return new AdminV4Service(repo, circulation);
}
