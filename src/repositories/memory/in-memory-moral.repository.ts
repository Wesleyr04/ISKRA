import crypto from "node:crypto";
import type {
  ArtworkStatus,
  Participant,
  ParticipantCredentialsRecord,
} from "@/domain/types/circulation";
import type { ResolvedTerritory } from "@/domain/types/dominio";
import type {
  ArtworkCollectionEntryRecord,
  ArtworkPinPlacement,
  ArtworkPinRecord,
  CollectionArtworkItemDTO,
  CreateArtworkPinResult,
  ParticipantActivityEventRecord,
  PublicArtworkPinItem,
  RemoveArtworkPinResult,
} from "@/domain/types/moral";
import { deriveParticipantAccentColor } from "@/lib/circulation/vulgo";
import type { RateLimitCheckResult } from "@/repositories/contracts/circulation.repository";
import type {
  MoralRepository,
  PinTargetArtworkCore,
} from "@/repositories/contracts/moral.repository";
import type { InMemoryCirculationRepository } from "./in-memory-circulation.repository";
import { DEFAULT_TEST_BOUNDARIES } from "./in-memory-dominio.repository";

const UUID_REGEX =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function getSaoPauloDateKey(date: Date): string {
  const parts = new Intl.DateTimeFormat("en-CA", {
    timeZone: "America/Sao_Paulo",
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
  }).formatToParts(date);
  const year = parts.find((p) => p.type === "year")?.value ?? "2026";
  const month = parts.find((p) => p.type === "month")?.value ?? "01";
  const day = parts.find((p) => p.type === "day")?.value ?? "01";
  return `${year}-${month}-${day}`;
}

export class MoralRepositoryRuleError extends Error {
  readonly code:
    | "ARTWORK_NOT_FOUND"
    | "ARTWORK_NOT_PUBLISHED"
    | "SELF_PIN_FORBIDDEN"
    | "PARTICIPANT_NOT_FOUND"
    | "PARTICIPANT_RESTRICTED"
    | "ALREADY_PINNED"
    | "DAILY_PIN_LIMIT_REACHED"
    | "ACTIVE_PIN_NOT_FOUND";

  constructor(code: MoralRepositoryRuleError["code"], message?: string) {
    super(message ?? code);
    this.code = code;
    this.name = "MoralRepositoryRuleError";
  }
}

/**
 * Repositório in-memory determinístico para testes da Fase 3 (Alfinetes, Coleção e Moral),
 * acoplado ao mesmo `InMemoryCirculationRepository` para testar regras de concorrência,
 * unicidade, estorno lógico de Produção e separação absoluta DOMÍNIO vs. MORAL.
 */
export class InMemoryMoralRepository implements MoralRepository {
  readonly pins: ArtworkPinRecord[] = [];
  readonly collectionEntries: ArtworkCollectionEntryRecord[] = [];
  readonly activityEvents: ParticipantActivityEventRecord[] = [];
  private readonly artworkLocks = new Map<string, Promise<void>>();

  constructor(private readonly core: InMemoryCirculationRepository) {}

  private async withArtworkLock<T>(
    artworkId: string,
    fn: () => Promise<T>
  ): Promise<T> {
    const prev = this.artworkLocks.get(artworkId) ?? Promise.resolve();
    let release!: () => void;
    const next = new Promise<void>((resolve) => {
      release = resolve;
    });
    const chained = prev.then(() => next);
    this.artworkLocks.set(artworkId, chained);

    await prev;
    try {
      return await fn();
    } finally {
      release();
      if (this.artworkLocks.get(artworkId) === chained) {
        this.artworkLocks.delete(artworkId);
      }
    }
  }

  /**
   * Sincroniza eventos `production_published` com as obras do `InMemoryCirculationRepository`
   * (espelhando o trigger PostgreSQL `trg_artworks_sync_production_moral_event`).
   */
  syncProductionEventsFromCore(now = new Date()): void {
    const nowIso = now.toISOString();
    for (const art of this.core.artworks.values()) {
      const existingIdx = this.activityEvents.findIndex(
        (e) =>
          e.source_table === "artworks" &&
          e.source_id === art.id &&
          e.event_type === "production_published"
      );

      if (art.status === "published") {
        if (existingIdx < 0) {
          this.activityEvents.push({
            id: crypto.randomUUID(),
            participant_id: art.participant_id,
            actor_participant_id: art.participant_id,
            artwork_id: art.id,
            event_type: "production_published",
            pillar: "production",
            source_table: "artworks",
            source_id: art.id,
            valid: true,
            created_at: art.created_at,
            reversed_at: null,
          });
        } else if (!this.activityEvents[existingIdx].valid) {
          this.activityEvents[existingIdx] = {
            ...this.activityEvents[existingIdx],
            valid: true,
            reversed_at: null,
          };
        }
      } else if (
        (art.status === "hidden" || art.status === "deleted") &&
        existingIdx >= 0 &&
        this.activityEvents[existingIdx].valid
      ) {
        this.activityEvents[existingIdx] = {
          ...this.activityEvents[existingIdx],
          valid: false,
          reversed_at: nowIso,
        };
      }
    }
  }

  /** Helper de teste: simula ocultação/remoção administrativa com estorno lógico auditado. */
  adminSetArtworkStatus(
    artworkId: string,
    nextStatus: ArtworkStatus,
    now = new Date()
  ): void {
    const art = this.core.artworks.get(artworkId);
    if (!art) return;
    this.core.artworks.set(artworkId, {
      ...art,
      status: nextStatus,
      updated_at: now.toISOString(),
    });
    this.syncProductionEventsFromCore(now);
  }

  async findArtworkCoreByIdOrSlug(
    identifier: string
  ): Promise<PinTargetArtworkCore | null> {
    const trimmed = identifier.trim();
    if (!trimmed) return null;

    if (UUID_REGEX.test(trimmed)) {
      const byId = this.core.artworks.get(trimmed);
      if (byId) {
        return {
          id: byId.id,
          slug: byId.slug,
          participant_id: byId.participant_id,
          status: byId.status,
        };
      }
    }

    for (const art of this.core.artworks.values()) {
      if (art.slug === trimmed || art.id === trimmed) {
        return {
          id: art.id,
          slug: art.slug,
          participant_id: art.participant_id,
          status: art.status,
        };
      }
    }

    return null;
  }

  async findParticipantById(id: string): Promise<Participant | null> {
    return this.core.participants.get(id) ?? null;
  }

  async findParticipantByVulgoSlug(
    vulgoSlug: string
  ): Promise<Participant | null> {
    return this.core.findParticipantByVulgoSlug(vulgoSlug);
  }

  async createParticipantWithCredentials(params: {
    readonly vulgo: string;
    readonly vulgoSlug: string;
    readonly pinHash: string;
    readonly accentColor: string;
  }): Promise<Participant> {
    const nowIso = new Date().toISOString();
    const id = crypto.randomUUID();
    const participant: Participant = {
      id,
      vulgo: params.vulgo,
      vulgo_slug: params.vulgoSlug,
      accent_color: params.accentColor,
      status: "active",
      created_at: nowIso,
    };
    this.core.participants.set(id, participant);
    this.core.credentials.set(id, {
      participant_id: id,
      pin_hash: params.pinHash,
      failed_attempts: 0,
      locked_until: null,
      updated_at: nowIso,
    });
    return participant;
  }

  async resolveTerritoryFromCoordinates(
    latitude: number,
    longitude: number
  ): Promise<ResolvedTerritory | null> {
    const rank = { neighborhood: 1, city: 2, state: 3 };
    const matches = DEFAULT_TEST_BOUNDARIES.filter((b) => {
      if (!b.active) return false;
      const [minLng, minLat, maxLng, maxLat] = b.bbox;
      return (
        longitude >= minLng &&
        longitude <= maxLng &&
        latitude >= minLat &&
        latitude <= maxLat
      );
    }).sort((a, b) => rank[a.territory_type] - rank[b.territory_type]);

    if (matches.length === 0) return null;
    const top = matches[0];
    return {
      location_scope: top.territory_type,
      detected_neighborhood_id: top.neighborhood_id,
      detected_city_slug: top.city_slug,
      detected_state_code: top.state_code,
    };
  }

  async findParticipantCredentialsByParticipantId(
    participantId: string
  ): Promise<ParticipantCredentialsRecord | null> {
    return this.core.credentials.get(participantId) ?? null;
  }

  async recordFailedPinAttempt(
    participantId: string,
    nextFailedAttempts: number,
    lockedUntilIso: string | null
  ): Promise<void> {
    const prev = this.core.credentials.get(participantId);
    if (!prev) return;
    this.core.credentials.set(participantId, {
      ...prev,
      failed_attempts: nextFailedAttempts,
      locked_until: lockedUntilIso,
      updated_at: new Date().toISOString(),
    });
  }

  async resetPinFailures(participantId: string): Promise<void> {
    const prev = this.core.credentials.get(participantId);
    if (!prev) return;
    this.core.credentials.set(participantId, {
      ...prev,
      failed_attempts: 0,
      locked_until: null,
      updated_at: new Date().toISOString(),
    });
  }

  async consumeRateLimit(
    scope: string,
    bucketKey: string,
    windowSeconds: number,
    maxRequests: number
  ): Promise<RateLimitCheckResult> {
    return this.core.consumeRateLimit(
      scope,
      bucketKey,
      windowSeconds,
      maxRequests
    );
  }

  async countActivePinsByArtwork(artworkId: string): Promise<number> {
    return this.pins.filter(
      (p) => p.artwork_id === artworkId && p.status === "active"
    ).length;
  }

  async hasParticipantEverPinnedArtwork(
    artworkId: string,
    participantId: string
  ): Promise<boolean> {
    return this.pins.some(
      (p) => p.artwork_id === artworkId && p.participant_id === participantId
    );
  }

  async findActivePinByArtworkAndParticipant(
    artworkId: string,
    participantId: string
  ): Promise<ArtworkPinRecord | null> {
    return (
      this.pins.find(
        (p) =>
          p.artwork_id === artworkId &&
          p.participant_id === participantId &&
          p.status === "active"
      ) ?? null
    );
  }

  async listActivePinsWithAuthors(
    artworkId: string,
    viewerParticipantId: string | null
  ): Promise<PublicArtworkPinItem[]> {
    return this.pins
      .filter((p) => p.artwork_id === artworkId && p.status === "active")
      .sort((a, b) => a.created_at.localeCompare(b.created_at))
      .map((p) => {
        const author = this.core.participants.get(p.participant_id);
        const resolvedSalve = p.salve ?? p.placement_data?.note ?? null;
        return {
          id: p.id,
          participant_vulgo: author?.vulgo ?? "Participante",
          participant_vulgo_slug: author?.vulgo_slug ?? "participante",
          participant_accent_color: author?.accent_color ?? "#ff4d2e",
          placement: {
            ...p.placement_data,
            note: resolvedSalve,
          },
          salve: resolvedSalve,
          created_at: p.created_at,
          is_mine: Boolean(
            viewerParticipantId && p.participant_id === viewerParticipantId
          ),
        };
      });
  }

  async createPinAtomic(params: {
    readonly artworkId: string;
    readonly participantId: string;
    readonly placementData: ArtworkPinPlacement;
    readonly salve?: string | null;
    readonly hexCellId?: string | null;
    readonly detectedStateCode?: string | null;
    readonly detectedCitySlug?: string | null;
    readonly detectedNeighborhoodId?: string | null;
    readonly maxNewPinsPerDay: number;
    readonly now?: Date;
  }): Promise<CreateArtworkPinResult> {
    return this.withArtworkLock(params.artworkId, async () => {
      const now = params.now ?? new Date();
      const nowIso = now.toISOString();
      const todayKey = getSaoPauloDateKey(now);

      const artwork = this.core.artworks.get(params.artworkId);
      if (!artwork) {
        throw new MoralRepositoryRuleError("ARTWORK_NOT_FOUND");
      }
      if (artwork.status !== "published") {
        throw new MoralRepositoryRuleError("ARTWORK_NOT_PUBLISHED");
      }
      if (artwork.participant_id === params.participantId) {
        throw new MoralRepositoryRuleError("SELF_PIN_FORBIDDEN");
      }

      const participant = this.core.participants.get(params.participantId);
      if (!participant) {
        throw new MoralRepositoryRuleError("PARTICIPANT_NOT_FOUND");
      }
      if (participant.status !== "active") {
        throw new MoralRepositoryRuleError("PARTICIPANT_RESTRICTED");
      }

      const alreadyActive = this.pins.some(
        (p) =>
          p.artwork_id === params.artworkId &&
          p.participant_id === params.participantId &&
          p.status === "active"
      );
      if (alreadyActive) {
        throw new MoralRepositoryRuleError("ALREADY_PINNED");
      }

      const hadPreviousPin = this.pins.some(
        (p) =>
          p.artwork_id === params.artworkId &&
          p.participant_id === params.participantId
      );

      const todayCount = this.pins.filter(
        (p) =>
          p.participant_id === params.participantId &&
          getSaoPauloDateKey(new Date(p.created_at)) === todayKey
      ).length;
      if (todayCount >= params.maxNewPinsPerDay) {
        throw new MoralRepositoryRuleError("DAILY_PIN_LIMIT_REACHED");
      }

      const pinId = crypto.randomUUID();
      const resolvedSalve =
        params.salve ?? params.placementData.note ?? null;
      const pinRecord: ArtworkPinRecord = {
        id: pinId,
        artwork_id: params.artworkId,
        participant_id: params.participantId,
        status: "active",
        placement_data: {
          ...params.placementData,
          note: resolvedSalve,
        },
        salve: resolvedSalve,
        hex_cell_id: params.hexCellId ?? null,
        detected_state_code: params.detectedStateCode ?? null,
        detected_city_slug: params.detectedCitySlug ?? null,
        detected_neighborhood_id: params.detectedNeighborhoodId ?? null,
        created_at: nowIso,
        removed_at: null,
      };
      this.pins.push(pinRecord);

      const isFirstPin = !hadPreviousPin;

      // Coleção 100% desacoplada dos alfinetes (gerenciada exclusivamente por collection_items)!

      // Livro-razão de Moral: índice único parcial (actor, artwork, event_type)
      const hasCirculationEvent = this.activityEvents.some(
        (e) =>
          e.actor_participant_id === params.participantId &&
          e.artwork_id === params.artworkId &&
          e.event_type === "circulation_pin_created"
      );
      if (!hasCirculationEvent) {
        this.activityEvents.push({
          id: crypto.randomUUID(),
          participant_id: params.participantId,
          actor_participant_id: params.participantId,
          artwork_id: params.artworkId,
          event_type: "circulation_pin_created",
          pillar: "circulation",
          source_table: "artwork_pins",
          source_id: pinId,
          valid: true,
          created_at: nowIso,
          reversed_at: null,
        });
      }

      const hasRecognitionEvent = this.activityEvents.some(
        (e) =>
          e.actor_participant_id === params.participantId &&
          e.artwork_id === params.artworkId &&
          e.event_type === "recognition_pin_received"
      );
      if (!hasRecognitionEvent) {
        this.activityEvents.push({
          id: crypto.randomUUID(),
          participant_id: artwork.participant_id,
          actor_participant_id: params.participantId,
          artwork_id: params.artworkId,
          event_type: "recognition_pin_received",
          pillar: "recognition",
          source_table: "artwork_pins",
          source_id: pinId,
          valid: true,
          created_at: nowIso,
          reversed_at: null,
        });
      }

      const hypeCount = this.pins.filter(
        (p) => p.artwork_id === params.artworkId && p.status === "active"
      ).length;

      return {
        pin_id: pinId,
        artwork_id: params.artworkId,
        participant_id: params.participantId,
        status: "active",
        placement_data: pinRecord.placement_data,
        created_at: nowIso,
        is_first_pin: isFirstPin,
        hype_count: hypeCount,
      };
    });
  }

  async removePinAtomic(params: {
    readonly artworkId: string;
    readonly participantId: string;
    readonly now?: Date;
  }): Promise<RemoveArtworkPinResult> {
    return this.withArtworkLock(params.artworkId, async () => {
      const nowIso = (params.now ?? new Date()).toISOString();
      const artwork = this.core.artworks.get(params.artworkId);
      if (!artwork) {
        throw new MoralRepositoryRuleError("ARTWORK_NOT_FOUND");
      }

      const idx = this.pins.findIndex(
        (p) =>
          p.artwork_id === params.artworkId &&
          p.participant_id === params.participantId &&
          p.status === "active"
      );
      if (idx < 0) {
        throw new MoralRepositoryRuleError("ACTIVE_PIN_NOT_FOUND");
      }

      const target = this.pins[idx];
      this.pins[idx] = {
        ...target,
        status: "removed",
        removed_at: nowIso,
      };

      const hypeCount = this.pins.filter(
        (p) => p.artwork_id === params.artworkId && p.status === "active"
      ).length;

      return {
        removed_pin_id: target.id,
        removed_at: nowIso,
        hype_count: hypeCount,
      };
    });
  }

  async isArtworkInCollection(
    participantId: string,
    artworkId: string
  ): Promise<boolean> {
    return this.collectionEntries.some(
      (c) => c.participant_id === participantId && c.artwork_id === artworkId
    );
  }

  async addArtworkToCollection(
    participantId: string,
    artworkId: string,
    now = new Date()
  ): Promise<void> {
    const exists = this.collectionEntries.some(
      (c) => c.participant_id === participantId && c.artwork_id === artworkId
    );
    if (exists) return;
    this.collectionEntries.push({
      id: crypto.randomUUID(),
      participant_id: participantId,
      artwork_id: artworkId,
      first_pin_id: "",
      acquired_at: now.toISOString(),
    });
  }

  async removeArtworkFromCollection(
    participantId: string,
    artworkId: string
  ): Promise<void> {
    const idx = this.collectionEntries.findIndex(
      (c) => c.participant_id === participantId && c.artwork_id === artworkId
    );
    if (idx >= 0) {
      this.collectionEntries.splice(idx, 1);
    }
  }

  async listParticipantCollection(
    participantId: string
  ): Promise<CollectionArtworkItemDTO[]> {
    const entries = this.collectionEntries
      .filter((c) => c.participant_id === participantId)
      .sort((a, b) => b.acquired_at.localeCompare(a.acquired_at));

    const results: CollectionArtworkItemDTO[] = [];
    for (const entry of entries) {
      const art = this.core.artworks.get(entry.artwork_id);
      if (!art || art.status !== "published") continue;

      const artist = this.core.participants.get(art.participant_id);
      const nb = this.core.neighborhoods.get(art.neighborhood_id);
      if (!artist || !nb) continue;

      const imgs = [...(this.core.artworkImages.get(art.id) ?? [])].sort(
        (a, b) => a.position - b.position
      );
      const cover = imgs[0];
      const hasActivePin = this.pins.some(
        (p) =>
          p.artwork_id === art.id &&
          p.participant_id === participantId &&
          p.status === "active"
      );

      results.push({
        entry_id: entry.id,
        acquired_at: entry.acquired_at,
        artwork_id: art.id,
        slug: art.slug,
        title: art.title,
        description: art.description,
        materials: art.materials ?? null,
        technical_sheet: art.technical_sheet ?? null,
        original_image_url: cover ? `memory://${cover.bucket}/${cover.path}` : null,
        artist: {
          vulgo: artist.vulgo,
          vulgo_slug: artist.vulgo_slug,
          accent_color:
            artist.accent_color ??
            deriveParticipantAccentColor(artist.vulgo_slug),
        },
        territory: {
          neighborhood_name: nb.name,
          city_name: nb.city_name,
          state_code: nb.state_code,
        },
        has_active_pin: hasActivePin,
      });
    }

    return results;
  }

  async listValidActivityEventsByParticipant(
    participantId: string
  ): Promise<ParticipantActivityEventRecord[]> {
    this.syncProductionEventsFromCore();
    return this.activityEvents.filter(
      (e) => e.participant_id === participantId && e.valid
    );
  }
}
