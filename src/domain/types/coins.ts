export const STREET_COIN_VALUES = [4, 3, 2, 1] as const;

export type StreetCoinValue = (typeof STREET_COIN_VALUES)[number];

/** Teto diário folgado por rede (Wi-Fi/CGNAT) sem abrir brecha para flood. */
export const MAX_DAILY_NETWORK_COINS = 16 as const;

/** Aviso editorial seco exibido quando o visitante não veio pelo QR físico da obra. */
export const STREET_PASS_LOCKED_NOTICE =
  "Só entra na rua · escaneie o QR da obra" as const;

export interface StreetPassPayload {
  readonly artwork_id: string;
  readonly slug: string;
  readonly visitor_id: string;
  readonly iat: number;
  readonly exp: number;
}

export interface StreetCoinThrowRecord {
  readonly id: string;
  readonly artwork_id: string;
  readonly coin_value: StreetCoinValue;
  readonly visitor_id: string;
  readonly device_day_hash: string;
  readonly network_day_hash: string;
  readonly day_brt: string;
  readonly created_at: string;
}

export interface StreetCoinWalletDTO {
  readonly dayBrt: string;
  readonly availableCoins: readonly StreetCoinValue[];
  readonly usedCoins: readonly StreetCoinValue[];
  readonly thrownOnArtwork: StreetCoinValue | null;
  readonly hasStreetPass: boolean;
  readonly moral: number;
}

export interface ThrowStreetCoinResultDTO {
  readonly ok: true;
  readonly artworkId: string;
  readonly slug: string;
  readonly vulgoSlug?: string;
  readonly coinValue: StreetCoinValue;
  readonly moral: number;
  readonly remainingCoins: readonly StreetCoinValue[];
  readonly usedCoins: readonly StreetCoinValue[];
  readonly dayBrt: string;
}
