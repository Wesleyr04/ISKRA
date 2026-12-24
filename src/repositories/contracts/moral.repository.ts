import type {
  ArtworkStatus,
  Participant,
  ParticipantCredentialsRecord,
} from "@/domain/types/circulation";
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
    viewerParticipantId: string
  ): Promise<PublicArtworkPinItem[]>;

  createPinAtomic(params: {
    readonly artworkId: string;
    readonly participantId: string;
    readonly placementData: ArtworkPinPlacement;
    readonly maxNewPinsPerDay: number;
    readonly now?: Date;
  }): Promise<CreateArtworkPinResult>;

  removePinAtomic(params: {
    readonly artworkId: string;
    readonly participantId: string;
    readonly now?: Date;
  }): Promise<RemoveArtworkPinResult>;

  listParticipantCollection(
    participantId: string
  ): Promise<CollectionArtworkItemDTO[]>;

  listValidActivityEventsByParticipant(
    participantId: string
  ): Promise<ParticipantActivityEventRecord[]>;
}
