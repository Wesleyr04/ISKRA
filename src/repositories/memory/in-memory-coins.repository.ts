import crypto from "node:crypto";
import {
  STREET_COIN_VALUES,
  type StreetCoinThrowRecord,
  type StreetCoinValue,
} from "@/domain/types/coins";
import {
  CoinsRepositoryConflictError,
  type AtomicCoinThrowResult,
  type CoinArtworkLookup,
  type CoinsRepository,
  type CoinWalletSnapshot,
} from "@/repositories/contracts/coins.repository";

export class InMemoryCoinsRepository implements CoinsRepository {
  readonly artworksById = new Map<
    string,
    {
      id: string;
      slug: string;
      qr_code: string;
      status: string;
      moral: number;
      vulgo_slug?: string;
    }
  >();

  readonly throws: StreetCoinThrowRecord[] = [];

  constructor(
    initialArtworks: readonly (Omit<CoinArtworkLookup, "moral"> & {
      moral?: number;
    })[] = []
  ) {
    for (const art of initialArtworks) {
      this.artworksById.set(art.id, {
        id: art.id,
        slug: art.slug,
        qr_code: art.qr_code,
        status: art.status,
        moral: art.moral ?? 0,
        vulgo_slug: art.vulgo_slug,
      });
    }
  }

  async findPublishedArtworkByQrCode(
    qrCode: string
  ): Promise<CoinArtworkLookup | null> {
    for (const art of this.artworksById.values()) {
      if (art.qr_code === qrCode && art.status === "published") {
        return { ...art };
      }
    }
    return null;
  }

  async findPublishedArtworkByIdOrSlug(
    identifier: string
  ): Promise<CoinArtworkLookup | null> {
    const byId = this.artworksById.get(identifier);
    if (byId && byId.status === "published") return { ...byId };

    for (const art of this.artworksById.values()) {
      if (art.slug === identifier && art.status === "published") {
        return { ...art };
      }
    }
    return null;
  }

  async getWalletSnapshotForArtwork(params: {
    readonly artworkId: string;
    readonly visitorId: string | null;
    readonly deviceDayHash: string;
    readonly dayBrt: string;
  }): Promise<CoinWalletSnapshot> {
    const art = this.artworksById.get(params.artworkId);
    const moral = art?.moral ?? 0;

    const usedSet = new Set<StreetCoinValue>();
    let thrownOnArtwork: StreetCoinValue | null = null;

    for (const rec of this.throws) {
      const sameActor =
        (params.visitorId !== null && rec.visitor_id === params.visitorId) ||
        rec.device_day_hash === params.deviceDayHash;

      if (!sameActor) continue;

      if (rec.artwork_id === params.artworkId) {
        thrownOnArtwork = rec.coin_value;
      }
      if (rec.day_brt === params.dayBrt) {
        usedSet.add(rec.coin_value);
      }
    }

    const usedCoins = STREET_COIN_VALUES.filter((v) => usedSet.has(v));
    const availableCoins = STREET_COIN_VALUES.filter((v) => !usedSet.has(v));

    return {
      usedCoins,
      availableCoins,
      thrownOnArtwork,
      moral,
    };
  }

  /**
   * 100% paridade atômica com a RPC PostgreSQL `throw_street_coin`:
   * validação + inserção + incremento de moral ocorrem sem `await` intermediário,
   * serializando chamadas simultâneas (`Promise.all`) contra gasto duplicado.
   */
  async throwStreetCoinAtomic(params: {
    readonly artworkId: string;
    readonly visitorId: string;
    readonly coinValue: StreetCoinValue;
    readonly deviceDayHash: string;
    readonly networkDayHash: string;
    readonly dayBrt: string;
    readonly networkDailyCap: number;
    readonly now?: Date;
  }): Promise<AtomicCoinThrowResult> {
    const art = this.artworksById.get(params.artworkId);
    if (!art || art.status !== "published") {
      throw new CoinsRepositoryConflictError(
        "ARTWORK_NOT_FOUND",
        "Obra não encontrada."
      );
    }

    // Regra (a): máximo 1 moeda por obra para este visitante ou aparelho
    const alreadyCoinedArtwork = this.throws.some(
      (t) =>
        t.artwork_id === params.artworkId &&
        (t.visitor_id === params.visitorId ||
          t.device_day_hash === params.deviceDayHash)
    );
    if (alreadyCoinedArtwork) {
      throw new CoinsRepositoryConflictError(
        "ARTWORK_ALREADY_COINED",
        "Você já jogou uma moeda nesta obra."
      );
    }

    // Regra (b): cada peso (4, 3, 2, 1) só pode ser usado uma vez por dia BRT
    const coinAlreadyUsedToday = this.throws.some(
      (t) =>
        t.day_brt === params.dayBrt &&
        t.coin_value === params.coinValue &&
        (t.visitor_id === params.visitorId ||
          t.device_day_hash === params.deviceDayHash)
    );
    if (coinAlreadyUsedToday) {
      throw new CoinsRepositoryConflictError(
        "COIN_ALREADY_USED_TODAY",
        `Você já usou a moeda +${params.coinValue} hoje. A carteira renova à meia-noite.`
      );
    }

    // Regra (c): teto diário folgado por rede (Wi-Fi/CGNAT)
    const networkCountToday = this.throws.filter(
      (t) =>
        t.network_day_hash === params.networkDayHash &&
        t.day_brt === params.dayBrt
    ).length;
    if (networkCountToday >= params.networkDailyCap) {
      throw new CoinsRepositoryConflictError(
        "NETWORK_DAILY_LIMIT_REACHED",
        "Limite diário de moedas desta rede atingido. Tente novamente amanhã."
      );
    }

    this.throws.push({
      id: crypto.randomUUID(),
      artwork_id: params.artworkId,
      coin_value: params.coinValue,
      visitor_id: params.visitorId,
      device_day_hash: params.deviceDayHash,
      network_day_hash: params.networkDayHash,
      day_brt: params.dayBrt,
      created_at: (params.now ?? new Date()).toISOString(),
    });

    art.moral += params.coinValue;

    const usedSet = new Set<StreetCoinValue>();
    for (const rec of this.throws) {
      if (
        rec.day_brt === params.dayBrt &&
        (rec.visitor_id === params.visitorId ||
          rec.device_day_hash === params.deviceDayHash)
      ) {
        usedSet.add(rec.coin_value);
      }
    }

    const usedCoins = STREET_COIN_VALUES.filter((v) => usedSet.has(v));
    const remainingCoins = STREET_COIN_VALUES.filter((v) => !usedSet.has(v));

    return {
      coinValue: params.coinValue,
      newMoral: art.moral,
      remainingCoins,
      usedCoins,
      dayBrt: params.dayBrt,
    };
  }
}
