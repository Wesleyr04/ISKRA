import "server-only";
import crypto from "node:crypto";
import type { SupabaseClient } from "@supabase/supabase-js";
import { adminBootstrapRequestSchema } from "@/domain/schemas/admin-setup.schema";
import { computeDailyNetworkHash } from "@/lib/circulation/network-hash";
import { getServerSupabaseEnv } from "@/lib/env";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";

export class AdminSetupServiceError extends Error {
  readonly status: number;
  readonly code: string;
  readonly retryAfterSeconds?: number;

  constructor(
    status: number,
    code: string,
    message: string,
    retryAfterSeconds?: number
  ) {
    super(message);
    this.status = status;
    this.code = code;
    this.retryAfterSeconds = retryAfterSeconds;
    this.name = "AdminSetupServiceError";
  }
}

export interface AdminSetupRateLimitResult {
  readonly allowed: boolean;
  readonly retryAfterSeconds: number;
}

export interface AdminSetupRepository {
  countActiveAdmins(): Promise<number>;
  consumeRateLimit(
    scope: string,
    bucketKey: string,
    windowSeconds: number,
    maxRequests: number
  ): Promise<AdminSetupRateLimitResult>;
  createOrUpdateBootstrapAuthUser(params: {
    readonly email: string;
    readonly password: string;
  }): Promise<{ readonly userId: string; readonly created: boolean }>;
  upsertActiveAdminProfile(params: {
    readonly userId: string;
    readonly displayName: string;
  }): Promise<void>;
  deactivateProfile(userId: string): Promise<void>;
  recordBootstrapAuditLog(params: {
    readonly adminId: string;
    readonly emailDomain: string;
    readonly authUserCreated: boolean;
  }): Promise<void>;
}

export interface AdminSetupServiceDeps {
  readonly repository: AdminSetupRepository;
  readonly setupSecret: string | undefined;
  readonly networkSaltSecret: string;
}

function timingSafeCompareSecrets(provided: string, expected: string): boolean {
  const hashProvided = crypto
    .createHash("sha256")
    .update(provided, "utf8")
    .digest();
  const hashExpected = crypto
    .createHash("sha256")
    .update(expected, "utf8")
    .digest();
  return (
    crypto.timingSafeEqual(hashProvided, hashExpected) &&
    provided.length === expected.length
  );
}

function isAlreadyRegisteredAuthError(message: string): boolean {
  const lower = message.toLowerCase();
  return (
    lower.includes("already been registered") ||
    lower.includes("already exists") ||
    lower.includes("duplicate")
  );
}

export class SupabaseAdminSetupRepository implements AdminSetupRepository {
  constructor(private readonly client: SupabaseClient) {}

  async countActiveAdmins(): Promise<number> {
    const { count, error } = await this.client
      .from("profiles")
      .select("id", { count: "exact", head: true })
      .eq("role", "admin")
      .eq("is_active", true);

    if (error) {
      throw new Error(`countActiveAdmins failed: ${error.code ?? error.message}`);
    }
    return typeof count === "number" ? count : 0;
  }

  async consumeRateLimit(
    scope: string,
    bucketKey: string,
    windowSeconds: number,
    maxRequests: number
  ): Promise<AdminSetupRateLimitResult> {
    const { data, error } = await this.client.rpc(
      "consume_security_rate_limit",
      {
        p_scope: scope,
        p_bucket_key: bucketKey,
        p_window_seconds: windowSeconds,
        p_max_requests: maxRequests,
      }
    );

    if (error || !Array.isArray(data) || data.length === 0) {
      throw new Error(
        `consumeRateLimit failed: ${error?.code ?? error?.message ?? "empty"}`
      );
    }

    const row = data[0] as {
      allowed: boolean;
      retry_after_seconds: number;
    };

    return {
      allowed: Boolean(row.allowed),
      retryAfterSeconds: Number(row.retry_after_seconds ?? 60),
    };
  }

  async createOrUpdateBootstrapAuthUser(params: {
    readonly email: string;
    readonly password: string;
  }): Promise<{ readonly userId: string; readonly created: boolean }> {
    const { data, error } = await this.client.auth.admin.createUser({
      email: params.email,
      password: params.password,
      email_confirm: true,
    });

    if (!error && data?.user?.id) {
      return { userId: data.user.id, created: true };
    }

    if (error && isAlreadyRegisteredAuthError(error.message ?? "")) {
      // Ainda existem 0 admins ativos: localiza o usuário existente e atualiza senha + confirmação
      let page = 1;
      const perPage = 200;
      while (page <= 10) {
        const { data: listData, error: listError } =
          await this.client.auth.admin.listUsers({ page, perPage });
        if (listError) {
          throw new Error(`listUsers failed: ${listError.message}`);
        }
        const users = listData?.users ?? [];
        const matched = users.find(
          (u) => (u.email ?? "").trim().toLowerCase() === params.email
        );
        if (matched?.id) {
          const { error: updError } =
            await this.client.auth.admin.updateUserById(matched.id, {
              password: params.password,
              email_confirm: true,
            });
          if (updError) {
            throw new Error(`updateUserById failed: ${updError.message}`);
          }
          return { userId: matched.id, created: false };
        }
        if (users.length < perPage) break;
        page += 1;
      }
    }

    throw new Error(`createUser failed: ${error?.message ?? "unknown"}`);
  }

  async upsertActiveAdminProfile(params: {
    readonly userId: string;
    readonly displayName: string;
  }): Promise<void> {
    const { error } = await this.client.from("profiles").upsert(
      {
        id: params.userId,
        role: "admin",
        display_name: params.displayName,
        is_active: true,
        updated_at: new Date().toISOString(),
      },
      { onConflict: "id" }
    );

    if (error) {
      throw new Error(`upsertActiveAdminProfile failed: ${error.code ?? error.message}`);
    }
  }

  async deactivateProfile(userId: string): Promise<void> {
    await this.client
      .from("profiles")
      .update({ is_active: false, updated_at: new Date().toISOString() })
      .eq("id", userId);
  }

  async recordBootstrapAuditLog(params: {
    readonly adminId: string;
    readonly emailDomain: string;
    readonly authUserCreated: boolean;
  }): Promise<void> {
    const { error } = await this.client.from("admin_audit_logs").insert({
      admin_id: params.adminId,
      action: "admin_bootstrap_created",
      entity_type: "profile",
      entity_id: params.adminId,
      changes: {
        role: "admin",
        is_active: true,
        auth_user_created: params.authUserCreated,
        email_domain: params.emailDomain,
      },
      reason: "Bootstrap único do primeiro administrador via /admin/setup",
    });

    if (error) {
      throw new Error(`recordBootstrapAuditLog failed: ${error.code ?? error.message}`);
    }
  }
}

export function createProductionAdminSetupService(): AdminSetupService | null {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) return null;

  const env = getServerSupabaseEnv();
  return new AdminSetupService({
    repository: new SupabaseAdminSetupRepository(adminClient),
    setupSecret: env.adminSetupSecret,
    networkSaltSecret:
      env.networkSaltSecret ?? "iskra-bootstrap-fallback-network-salt",
  });
}

/**
 * Verifica no servidor se o bootstrap administrativo único está disponível:
 * exige `ISKRA_ADMIN_SETUP_SECRET` configurada (>= 16 chars) + `0` admins ativos.
 */
export async function isAdminBootstrapAvailable(): Promise<boolean> {
  const service = createProductionAdminSetupService();
  if (!service) return false;
  return service.isBootstrapAvailable();
}

export class AdminSetupService {
  constructor(private readonly deps: AdminSetupServiceDeps) {}

  async isBootstrapAvailable(): Promise<boolean> {
    if (!this.deps.setupSecret || this.deps.setupSecret.length < 16) {
      return false;
    }
    try {
      const activeAdmins = await this.deps.repository.countActiveAdmins();
      return activeAdmins === 0;
    } catch {
      return false;
    }
  }

  async executeBootstrap(params: {
    readonly rawBody: unknown;
    readonly clientIp: string;
  }): Promise<{ readonly ok: true; readonly email: string }> {
    // 1. Segredo não configurado no servidor -> bloqueio silencioso (404)
    if (!this.deps.setupSecret || this.deps.setupSecret.length < 16) {
      throw new AdminSetupServiceError(404, "NOT_FOUND", "Recurso não encontrado.");
    }

    // 2. Já existe ao menos 1 admin ativo -> bootstrap permanentemente encerrado (404)
    let initialCount: number;
    try {
      initialCount = await this.deps.repository.countActiveAdmins();
    } catch (err) {
      console.error("[ISKRA:adminSetup.countActiveAdmins]", {
        error_name: err instanceof Error ? err.name : "UnknownError",
      });
      throw new AdminSetupServiceError(
        500,
        "ADMIN_SETUP_FAILED",
        "Não foi possível concluir a configuração agora. Tente novamente em instantes."
      );
    }

    if (initialCount > 0) {
      throw new AdminSetupServiceError(404, "NOT_FOUND", "Recurso não encontrado.");
    }

    // 3. Rate limit por network_hash antes de validar o código de ativação
    const networkHash = computeDailyNetworkHash(
      params.clientIp,
      this.deps.networkSaltSecret
    );
    try {
      const rate = await this.deps.repository.consumeRateLimit(
        "admin_setup:network",
        networkHash,
        900, // 15 minutos
        5
      );
      if (!rate.allowed) {
        throw new AdminSetupServiceError(
          429,
          "RATE_LIMITED",
          "Muitas tentativas de ativação. Aguarde alguns minutos antes de tentar novamente.",
          rate.retryAfterSeconds
        );
      }
    } catch (err) {
      if (err instanceof AdminSetupServiceError) throw err;
      console.error("[ISKRA:adminSetup.rateLimit]", {
        error_name: err instanceof Error ? err.name : "UnknownError",
      });
      throw new AdminSetupServiceError(
        500,
        "ADMIN_SETUP_FAILED",
        "Não foi possível concluir a configuração agora. Tente novamente em instantes."
      );
    }

    // 4. Validação Zod (e-mail, senha >= 12, confirmação e código)
    const parsed = adminBootstrapRequestSchema.safeParse(params.rawBody);
    if (!parsed.success) {
      throw new AdminSetupServiceError(
        400,
        "VALIDATION_ERROR",
        parsed.error.issues[0]?.message ?? "Dados inválidos para ativação."
      );
    }

    // 5. Comparação em tempo constante do código de ativação (sem jamais logar valores)
    const secretMatches = timingSafeCompareSecrets(
      parsed.data.setupSecret,
      this.deps.setupSecret
    );
    if (!secretMatches) {
      throw new AdminSetupServiceError(
        403,
        "INVALID_SETUP_SECRET",
        "Código de ativação inválido."
      );
    }

    // 6..7. Criar/atualizar usuário no Supabase Auth e vincular como admin em public.profiles
    try {
      const authResult =
        await this.deps.repository.createOrUpdateBootstrapAuthUser({
          email: parsed.data.email,
          password: parsed.data.password,
        });

      // Dupla checagem anti-corrida antes de ativar perfil
      const recheckBefore = await this.deps.repository.countActiveAdmins();
      if (recheckBefore > 0) {
        throw new AdminSetupServiceError(
          404,
          "NOT_FOUND",
          "Recurso não encontrado."
        );
      }

      await this.deps.repository.upsertActiveAdminProfile({
        userId: authResult.userId,
        displayName: "Administrador ISKRA",
      });

      // Verificação pós-upsert: se houve corrida simultânea resultando em > 1 admin, desativa este e aborta
      const recheckAfter = await this.deps.repository.countActiveAdmins();
      if (recheckAfter > 1) {
        await this.deps.repository
          .deactivateProfile(authResult.userId)
          .catch(() => {});
        throw new AdminSetupServiceError(
          404,
          "NOT_FOUND",
          "Recurso não encontrado."
        );
      }

      const emailDomain = parsed.data.email.split("@")[1] ?? "unknown";
      await this.deps.repository.recordBootstrapAuditLog({
        adminId: authResult.userId,
        emailDomain,
        authUserCreated: authResult.created,
      });

      return { ok: true, email: parsed.data.email };
    } catch (err) {
      if (err instanceof AdminSetupServiceError) throw err;
      // Log sanitizado no servidor (jamais registra senha ou setupSecret)
      console.error("[ISKRA:adminSetup.execute]", {
        error_name: err instanceof Error ? err.name : "UnknownError",
        error_code: "ADMIN_SETUP_FAILED",
      });
      throw new AdminSetupServiceError(
        500,
        "ADMIN_SETUP_FAILED",
        "Não foi possível concluir a configuração agora. Tente novamente em instantes."
      );
    }
  }
}
