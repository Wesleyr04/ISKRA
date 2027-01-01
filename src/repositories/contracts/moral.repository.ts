import type {
  ArtworkStatus,
  Participant,
  ParticipantCredentialsRecord,
} from "@/domain/types/circulation";
import type { ResolvedTerritory } from "@/domain/types/dominio";
import type {
  ArtworkPinPlacement,
  ArtworkPinRecord,
  CollectionArtworkItemDTO,
  CreateArtworkPinResult,
  ParticipantActivityEventRecord,
  PublicArtworkPinItem,
  RemoveArtworkPinResult,
} from "@/domain/types/moral";
import type { RateLimitCheckResult } from "./circulation.repository";

export interface PinTargetArtworkCore {
  readonly id: string;
  readonly slug: string;
  readonly participant_id: string;
  readonly status: ArtworkStatus;
}

export interface MoralRepository {
  findArtworkCoreByIdOrSlug(
    identifier: string
  ): Promise<PinTargetArtworkCore | null>;

  findParticipantById(id: string): Promise<Participant | null>;
  findParticipantByVulgoSlug(vulgoSlug: string): Promise<Participant | null>;

  createParticipantWithCredentials(params: {
    readonly vulgo: string;
    readonly vulgoSlug: string;
    readonly pinHash: string;
    readonly accentColor: string;
  }): Promise<Participant>;

  resolveTerritoryFromCoordinates?(
    latitude: number,
    longitude: number,
    toleranceMeters?: number
  ): Promise<ResolvedTerritory | null>;

  findParticipantCredentialsByParticipantId(
    participantId: string
  ): Promise<ParticipantCredentialsRecord | null>;

  recordFailedPinAttempt(
    participantId: string,
    nextFailedAttempts: number,
    lockedUntilIso: string | null
  ): Promise<void>;

  resetPinFailures(participantId: string): Promise<void>;

  consumeRateLimit(
    scope: string,
    bucketKey: string,
    windowSeconds: number,
    maxRequests: number
  ): Promise<RateLimitCheckResult>;

  countActivePinsByArtwork(artworkId: string): Promise<number>;

  hasParticipantEverPinnedArtwork(
    artworkId: string,
    participantId: string
  ): Promise<boolean>;

  findActivePinByArtworkAndParticipant(
    artworkId: string,
    participantId: string
  ): Promise<ArtworkPinRecord | null>;

  listActivePinsWithAuthors(
    artworkId: string,
    viewerParticipantId: string | null
  ): Promise<PublicArtworkPinItem[]>;

  createPinAtomic(params: {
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
  }): Promise<CreateArtworkPinResult>;

  removePinAtomic(params: {
    readonly artworkId: string;
    readonly participantId: string;
    readonly now?: Date;
  }): Promise<RemoveArtworkPinResult>;

  isArtworkInCollection(
    participantId: string,
    artworkId: string
  ): Promise<boolean>;

  addArtworkToCollection(
    participantId: string,
    artworkId: string,
    now?: Date
  ): Promise<void>;

  removeArtworkFromCollection(
    participantId: string,
    artworkId: string
  ): Promise<void>;

  listParticipantCollection(
    participantId: string
  ): Promise<CollectionArtworkItemDTO[]>;

  listValidActivityEventsByParticipant(
    participantId: string
  ): Promise<ParticipantActivityEventRecord[]>;
}
