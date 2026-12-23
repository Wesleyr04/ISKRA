import "server-only";
import type { SupabaseClient } from "@supabase/supabase-js";
import { isUuidIdentifier } from "@/domain/schemas/sparks.schema";
import { isStreetCoinValue } from "@/domain/schemas/coins.schema";
import {
  STREET_COIN_VALUES,
  type StreetCoinValue,
} from "@/domain/types/coins";
import {
  CoinsRepositoryConflictError,
  type AtomicCoinThrowResult,
  type CoinArtworkLookup,
  type CoinsRepository,
  type CoinWalletSnapshot,
} from "@/repositories/contracts/coins.repository";

function isMissingCoinsSchemaError(
  error: { code?: string; message?: string } | null
): boolean {
  if (!error) return false;
  const code = error.code ?? "";
  const msg = (error.message ?? "").toLowerCase();
  return (
    code === "42P01" ||
    code === "42703" ||
    code === "PGRST205" ||
    (msg.includes("does not exist") &&
      (msg.includes("street_coin_throws") || msg.includes("moral")))
  );
}

function extractParticipantSlug(
  participants:
    | { vulgo_slug?: string | null }
    | Array<{ vulgo_slug?: string | null }>
    | null
    | undefined
): string | undefined {
  if (!participants) return undefined;
  if (Array.isArray(participants)) {
    return participants[0]?.vulgo_slug ?? undefined;
  }
  return participants.vulgo_slug ?? undefined;
}

export class SupabaseCoinsRepository implements CoinsRepository {
  constructor(private readonly client: SupabaseClient) {}

  async findPublishedArtworkByQrCode(
    qrCode: string
  ): Promise<CoinArtworkLookup | null> {
    const primary = await this.client
      .from("artworks")
      .select("id, slug, qr_code, status, moral, participants(vulgo_slug)")
      .eq("qr_code", qrCode)
      .eq("status", "published")
      .maybeSingle();

    if (primary.error && isMissingCoinsSchemaError(primary.error)) {
      const legacy = await this.client
        .from("artworks")
        .select("id, slug, qr_code, status, participants(vulgo_slug)")
        .eq("qr_code", qrCode)
        .eq("status", "published")
        .maybeSingle();
      if (legacy.error) throw new Error(legacy.error.message);
      if (!legacy.data) return null;
      const row = legacy.data as {
        id: string;
        slug: string;
        qr_code: string;
        status: string;
        participants?: { vulgo_slug?: string | null } | Array<{ vulgo_slug?: string | null }> | null;
      };
      return {
        id: row.id,
        slug: row.slug,
        qr_code: row.qr_code,
        status: row.status,
        moral: 0,
        vulgo_slug: extractParticipantSlug(row.participants),
      };
    }

    if (primary.error) throw new Error(primary.error.message);
    if (!primary.data) return null;

    const row = primary.data as {
      id: string;
      slug: string;
      qr_code: string;
      status: string;
      moral?: number | null;
      participants?: { vulgo_slug?: string | null } | Array<{ vulgo_slug?: string | null }> | null;
    };

    return {
      id: row.id,
      slug: row.slug,
      qr_code: row.qr_code,
      status: row.status,
      moral: Number(row.moral ?? 0),
      vulgo_slug: extractParticipantSlug(row.participants),
    };
  }

  async findPublishedArtworkByIdOrSlug(
    identifier: string
  ): Promise<CoinArtworkLookup | null> {
    const column = isUuidIdentifier(identifier) ? "id" : "slug";

    const primary = await this.client
      .from("artworks")
      .select("id, slug, qr_code, status, moral, participants(vulgo_slug)")
      .eq(column, identifier)
      .eq("status", "published")
      .maybeSingle();

    if (primary.error && isMissingCoinsSchemaError(primary.error)) {
      const legacy = await this.client
        .from("artworks")
        .select("id, slug, qr_code, status, participants(vulgo_slug)")
        .eq(column, identifier)
        .eq("status", "published")
        .maybeSingle();
      if (legacy.error) throw new Error(legacy.error.message);
      if (!legacy.data) return null;
      const row = legacy.data as {
        id: string;
        slug: string;
        qr_code: string;
        status: string;
        participants?: { vulgo_slug?: string | null } | Array<{ vulgo_slug?: string | null }> | null;
      };
      return {
        id: row.id,
        slug: row.slug,
        qr_code: row.qr_code,
        status: row.status,
        moral: 0,
        vulgo_slug: extractParticipantSlug(row.participants),
      };
    }

    if (primary.error) throw new Error(primary.error.message);
    if (!primary.data) return null;

    const row = primary.data as {
      id: string;
      slug: string;
      qr_code: string;
      status: string;
      moral?: number | null;
      participants?: { vulgo_slug?: string | null } | Array<{ vulgo_slug?: string | null }> | null;
    };

    return {
      id: row.id,
      slug: row.slug,
      qr_code: row.qr_code,
      status: row.status,
      moral: Number(row.moral ?? 0),
      vulgo_slug: extractParticipantSlug(row.participants),
    };
  }

  async getWalletSnapshotForArtwork(params: {
    readonly artworkId: string;
    readonly visitorId: string | null;
    readonly deviceDayHash: string;
    readonly dayBrt: string;
  }): Promise<CoinWalletSnapshot> {
    let moral = 0;
    const { data: artData, error: artError } = await this.client
      .from("artworks")
      .select("moral")
      .eq("id", params.artworkId)
      .maybeSingle();

    if (artError && !isMissingCoinsSchemaError(artError)) {
      throw new Error(artError.message);
    }
    if (artData) {
      moral = Number((artData as { moral?: number | null }).moral ?? 0);
    }

    const actorFilter = params.visitorId
      ? `visitor_id.eq.${params.visitorId},device_day_hash.eq.${params.deviceDayHash}`
      : `device_day_hash.eq.${params.deviceDayHash}`;

    const [dayRes, artThrowRes] = await Promise.all([
      this.client
        .from("street_coin_throws")
        .select("coin_value")
        .eq("day_brt", params.dayBrt)
        .or(actorFilter),
      this.client
        .from("street_coin_throws")
        .select("coin_value")
        .eq("artwork_id", params.artworkId)
        .or(actorFilter)
        .limit(1)
        .maybeSingle(),
    ]);

    if (
      (dayRes.error && isMissingCoinsSchemaError(dayRes.error)) ||
      (artThrowRes.error && isMissingCoinsSchemaError(artThrowRes.error))
    ) {
      return {
        usedCoins: [],
        availableCoins: [...STREET_COIN_VALUES],
        thrownOnArtwork: null,
        moral,
      };
    }
    if (dayRes.error) throw new Error(dayRes.error.message);
    if (artThrowRes.error) throw new Error(artThrowRes.error.message);

    const usedSet = new Set<StreetCoinValue>();
    for (const row of (dayRes.data ?? []) as Array<{ coin_value: number }>) {
      if (isStreetCoinValue(row.coin_value)) {
        usedSet.add(row.coin_value);
      }
    }

    const rawThrown = (artThrowRes.data as { coin_value?: number } | null)?.coin_value;
    const thrownOnArtwork = isStreetCoinValue(rawThrown) ? rawThrown : null;

    const usedCoins = STREET_COIN_VALUES.filter((v) => usedSet.has(v));
    const availableCoins = STREET_COIN_VALUES.filter((v) => !usedSet.has(v));

    return {
      usedCoins,
      availableCoins,
      thrownOnArtwork,
      moral,
    };
  }

  async throwStreetCoinAtomic(params: {
    readonly artworkId: string;
    readonly visitorId: string;
    readonly coinValue: StreetCoinValue;
    readonly deviceDayHash: string;
    readonly networkDayHash: string;
    readonly dayBrt: string;
    readonly networkDailyCap: number;
  }): Promise<AtomicCoinThrowResult> {
    const { data, error } = await this.client.rpc("throw_street_coin", {
      p_artwork_id: params.artworkId,
      p_visitor_id: params.visitorId,
      p_coin_value: params.coinValue,
      p_device_day_hash: params.deviceDayHash,
      p_network_day_hash: params.networkDayHash,
      p_day_brt: params.dayBrt,
      p_network_daily_cap: params.networkDailyCap,
    });

    if (error) {
      const msg = error.message ?? "";
      if (msg.includes("ARTWORK_NOT_FOUND")) {
        throw new CoinsRepositoryConflictError(
          "ARTWORK_NOT_FOUND",
          "Obra não encontrada."
        );
      }
      if (
        msg.includes("ARTWORK_ALREADY_COINED") ||
        msg.includes("uq_street_coins_artwork_")
      ) {
        throw new CoinsRepositoryConflictError(
          "ARTWORK_ALREADY_COINED",
          "Você já jogou uma moeda nesta obra."
        );
      }
      if (
        msg.includes("COIN_ALREADY_USED_TODAY") ||
        msg.includes("uq_street_coins_visitor_day_value") ||
        msg.includes("uq_street_coins_device_day_value")
      ) {
        throw new CoinsRepositoryConflictError(
          "COIN_ALREADY_USED_TODAY",
          `Você já usou a moeda +${params.coinValue} hoje. A carteira renova à meia-noite.`
        );
      }
      if (msg.includes("NETWORK_DAILY_LIMIT_REACHED")) {
        throw new CoinsRepositoryConflictError(
          "NETWORK_DAILY_LIMIT_REACHED",
          "Limite diário de moedas desta rede atingido. Tente novamente amanhã."
        );
      }
      throw new Error(`Falha ao registrar moeda de rua: ${msg}`);
    }

    const row = (Array.isArray(data) ? data[0] : data) as
      | {
          coin_value?: number;
          new_moral?: number;
          remaining_coins?: number[];
          used_coins?: number[];
          day_brt?: string;
        }
      | null
      | undefined;

    if (!row || !isStreetCoinValue(row.coin_value)) {
      throw new Error("RPC throw_street_coin retornou resposta inválida.");
    }

    const remainingCoins = (row.remaining_coins ?? []).filter(isStreetCoinValue);
    const usedCoins = (row.used_coins ?? []).filter(isStreetCoinValue);

    return {
      coinValue: row.coin_value,
      newMoral: Number(row.new_moral ?? 0),
      remainingCoins,
      usedCoins,
      dayBrt: String(row.day_brt ?? params.dayBrt),
    };
  }
}
