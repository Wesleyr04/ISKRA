import type { StreetCoinValue } from "@/domain/types/coins";

export interface CoinArtworkLookup {
  readonly id: string;
  readonly slug: string;
  readonly qr_code: string;
  readonly status: string;
  readonly moral: number;
  readonly vulgo_slug?: string;
}

export interface AtomicCoinThrowResult {
  readonly coinValue: StreetCoinValue;
  readonly newMoral: number;
  readonly remainingCoins: readonly StreetCoinValue[];
  readonly usedCoins: readonly StreetCoinValue[];
  readonly dayBrt: string;
}

export interface CoinWalletSnapshot {
  readonly usedCoins: readonly StreetCoinValue[];
  readonly availableCoins: readonly StreetCoinValue[];
  readonly thrownOnArtwork: StreetCoinValue | null;
  readonly moral: number;
}

export type CoinsRepositoryErrorCode =
  | "ARTWORK_NOT_FOUND"
  | "ARTWORK_ALREADY_COINED"
  | "COIN_ALREADY_USED_TODAY"
  | "NETWORK_DAILY_LIMIT_REACHED";

export class CoinsRepositoryConflictError extends Error {
  readonly code: CoinsRepositoryErrorCode;

  constructor(code: CoinsRepositoryErrorCode, message: string) {
    super(message);
    this.code = code;
    this.name = "CoinsRepositoryConflictError";
  }
}

export interface CoinsRepository {
  findPublishedArtworkByQrCode(qrCode: string): Promise<CoinArtworkLookup | null>;

  findPublishedArtworkByIdOrSlug(
    identifier: string
  ): Promise<CoinArtworkLookup | null>;

  getWalletSnapshotForArtwork(params: {
    readonly artworkId: string;
    readonly visitorId: string | null;
    readonly deviceDayHash: string;
    readonly dayBrt: string;
  }): Promise<CoinWalletSnapshot>;

  throwStreetCoinAtomic(params: {
    readonly artworkId: string;
    readonly visitorId: string;
    readonly coinValue: StreetCoinValue;
    readonly deviceDayHash: string;
    readonly networkDayHash: string;
    readonly dayBrt: string;
    readonly networkDailyCap: number;
    readonly now?: Date;
  }): Promise<AtomicCoinThrowResult>;
}
