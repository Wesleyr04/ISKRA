import type {
  ArtworkMediaBucket,
  ArtworkStatus,
  ArtworkTechnicalSheet,
  DeclaredUploadFileSpec,
  Neighborhood,
  Participant,
  ParticipantCredentialsRecord,
  PublicArtworkDTO,
  PublicParticipantProfileDTO,
  UploadSessionRecord,
  V4AdminAuditLog,
  V4Artwork,
  V4ArtworkImage,
  V4MediaBucket,
} from "@/domain/types/circulation";

export interface RateLimitCheckResult {
  readonly allowed: boolean;
  readonly currentCount: number;
  readonly retryAfterSeconds: number;
}

export interface AtomicArtworkCreationParams {
  readonly isNewParticipant: boolean;
  readonly existingParticipantId?: string;
  readonly vulgo: string;
  readonly vulgoSlug: string;
  readonly accentColor: string;
  readonly pinHash?: string;
  readonly neighborhoodId: string;
  readonly qrCode: string;
  readonly slug: string;
  readonly title: string;
  readonly description: string;
  readonly materials: string | null;
  readonly technicalSheet: ArtworkTechnicalSheet | null;
  readonly status: "pending" | "published";
  readonly audioBucket: ArtworkMediaBucket | null;
  readonly audioPath: string | null;
  readonly audioTitle: string | null;
  readonly images: readonly {
    readonly bucket: ArtworkMediaBucket;
    readonly path: string;
    readonly position: 0 | 1 | 2;
    readonly width: number;
    readonly height: number;
    readonly file_hash: string;
  }[];
  readonly contactValue: string | null;
  readonly maxArtworksPerDay: number;
}

export interface AtomicArtworkCreationResult {
  readonly artwork_id: string;
  readonly participant_id: string;
  readonly qr_code: string;
  readonly slug: string;
  readonly status: ArtworkStatus;
}

export interface ListPublishedArtworksFilter {
  readonly state?: string;
  readonly city?: string;
  readonly neighborhood?: string;
  readonly vulgo?: string;
  readonly limit?: number;
}

export interface CirculationRepository {
  findParticipantByVulgoSlug(vulgoSlug: string): Promise<Participant | null>;
  findParticipantWithCredentials(vulgoSlug: string): Promise<{
    participant: Participant;
    credentials: ParticipantCredentialsRecord;
  } | null>;
  updateParticipantPinLock(
    participantId: string,
    failedAttempts: number,
    lockedUntilIso: string | null
  ): Promise<void>;

  listActiveNeighborhoods(): Promise<Neighborhood[]>;
  findNeighborhoodById(id: string): Promise<Neighborhood | null>;
  findOrCreateMunicipalFallbackNeighborhood?(input: {
    readonly stateCode: string;
    readonly citySlug: string;
    readonly cityName: string;
  }): Promise<Neighborhood | null>;
  listActiveMunicipalCities?(): Promise<
    Array<{ state_code: string; city_slug: string; city_name: string }>
  >;

  createUploadSession(input: {
    id: string;
    vulgoSlug: string;
    networkHash: string;
    declaredFiles: readonly DeclaredUploadFileSpec[];
    expiresAtIso: string;
  }): Promise<UploadSessionRecord>;
  findUploadSessionById(id: string): Promise<UploadSessionRecord | null>;
  markUploadSessionStatus(
    id: string,
    status: "completed" | "aborted" | "expired"
  ): Promise<void>;

  consumeRateLimit(
    scope: string,
    bucketKey: string,
    windowSeconds: number,
    maxRequests: number
  ): Promise<RateLimitCheckResult>;

  createArtworkWithParticipantAtomic(
    params: AtomicArtworkCreationParams
  ): Promise<AtomicArtworkCreationResult>;

  countArtworksCreatedSinceByParticipant(
    participantId: string,
    sinceIso: string
  ): Promise<number>;

  hasParticipantImageWithHash(
    participantId: string,
    fileHash: string
  ): Promise<boolean>;

  deleteArtworkByArtistAtomic(params: {
    readonly artworkId: string;
    readonly participantId: string;
  }): Promise<{
    readonly slug: string;
    readonly vulgoSlug: string;
    readonly mediaFiles: readonly {
      readonly bucket: ArtworkMediaBucket;
      readonly path: string;
    }[];
  } | null>;

  listPublishedArtworks(
    filter?: ListPublishedArtworksFilter
  ): Promise<PublicArtworkDTO[]>;
  findPublicArtworkBySlug(slug: string): Promise<PublicArtworkDTO | null>;
  findArtworkById(id: string): Promise<{
    artwork: V4Artwork;
    images: V4ArtworkImage[];
  } | null>;
  findParticipantProfileBySlug(
    vulgoSlug: string
  ): Promise<PublicParticipantProfileDTO | null>;

  promoteArtworkRecord(params: {
    artworkId: string;
    imagePaths: readonly { id: string; bucket: ArtworkMediaBucket; path: string }[];
    audioBucket: ArtworkMediaBucket | null;
    audioPath: string | null;
  }): Promise<void>;

  recordAdminAuditLog(entry: {
    adminId: string;
    action: string;
    entityType: string;
    entityId: string;
    changes: Record<string, unknown>;
    reason?: string | null;
  }): Promise<V4AdminAuditLog>;
}

export interface SignedUploadTarget {
  readonly path: string;
  readonly signedUrl: string;
  readonly token: string;
}

export interface StoredObjectMetadata {
  readonly sizeBytes: number;
  readonly contentType?: string;
}

export interface CirculationStorageAdapter {
  createQuarantineSignedUpload(path: string): Promise<SignedUploadTarget>;
  downloadBuffer(bucket: V4MediaBucket, path: string): Promise<Buffer>;
  getObjectMetadata(
    bucket: V4MediaBucket,
    path: string
  ): Promise<StoredObjectMetadata>;
  downloadHeaderRange(
    bucket: V4MediaBucket,
    path: string,
    maxBytes: number
  ): Promise<Buffer>;
  copyObject(params: {
    readonly sourceBucket: V4MediaBucket;
    readonly sourcePath: string;
    readonly destinationBucket: ArtworkMediaBucket;
    readonly destinationPath: string;
    readonly contentType: string;
  }): Promise<void>;
  uploadBuffer(
    bucket: V4MediaBucket,
    path: string,
    buffer: Buffer,
    contentType: string
  ): Promise<void>;
  exists(bucket: V4MediaBucket, path: string): Promise<boolean>;
  removeFiles(bucket: V4MediaBucket, paths: readonly string[]): Promise<void>;
  getPublicUrl(bucket: ArtworkMediaBucket, path: string): string;
}
