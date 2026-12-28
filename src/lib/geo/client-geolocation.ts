"use client";

export interface GeoPositionResult {
  readonly ok: true;
  readonly latitude: number;
  readonly longitude: number;
  readonly accuracy_meters: number;
}

export interface GeoErrorResult {
  readonly ok: false;
  readonly kind:
    | "permission_denied"
    | "signal_unavailable"
    | "timeout"
    | "unsupported";
  readonly message: string;
  readonly canRetry: boolean;
}

export type ClientGeolocationOutcome = GeoPositionResult | GeoErrorResult;

export const PERMISSION_DENIED_MESSAGE =
  "A localização está bloqueada neste navegador. Libere no ícone de cadeado ao lado do endereço — ou abra este link no Chrome ou Safari se estiver no navegador interno do WhatsApp.";

export const SIGNAL_ERROR_MESSAGE =
  "Sinal de GPS fraco ou tempo esgotado. Tente novamente em um local mais aberto.";

export const UNSUPPORTED_GEO_MESSAGE =
  "Este navegador não oferece suporte à localização por GPS.";

function queryPositionOnce(
  options: PositionOptions
): Promise<GeolocationPosition> {
  return new Promise((resolve, reject) => {
    navigator.geolocation.getCurrentPosition(resolve, reject, options);
  });
}

async function checkPermissionState(): Promise<PermissionState | null> {
  try {
    if (
      typeof navigator !== "undefined" &&
      "permissions" in navigator &&
      typeof navigator.permissions?.query === "function"
    ) {
      const status = await navigator.permissions.query({
        name: "geolocation" as PermissionName,
      });
      return status.state;
    }
  } catch {
    // Safari/WebViews antigos podem não suportar permissions.query({ name: 'geolocation' })
  }
  return null;
}

/**
 * Captura robusta de localização GPS no navegador:
 * - Consulta `navigator.permissions.query({ name: 'geolocation' })` (com try/catch)
 *   para evitar falsos positivos de "GPS desligado";
 * - Tenta primeiro com `enableHighAccuracy: true`, `timeout: 12000`, `maximumAge: 30000`;
 * - Em erro de sinal (`code === 2`) ou tempo (`code === 3`), tenta fallback automático com
 *   `enableHighAccuracy: false` antes de acusar erro definitivo;
 * - Diferencia explicitamente `code === 1` (`PERMISSION_DENIED`) de erros de sinal/timeout.
 */
export async function requestDeviceGeolocation(params?: {
  timeoutMs?: number;
}): Promise<ClientGeolocationOutcome> {
  if (
    typeof navigator === "undefined" ||
    !("geolocation" in navigator) ||
    typeof navigator.geolocation?.getCurrentPosition !== "function"
  ) {
    return {
      ok: false,
      kind: "unsupported",
      message: UNSUPPORTED_GEO_MESSAGE,
      canRetry: false,
    };
  }

  const timeout = params?.timeoutMs ?? 12000;
  const maximumAge = 30000;

  const permState = await checkPermissionState();
  if (permState === "denied") {
    return {
      ok: false,
      kind: "permission_denied",
      message: PERMISSION_DENIED_MESSAGE,
      canRetry: true,
    };
  }

  try {
    const pos = await queryPositionOnce({
      enableHighAccuracy: true,
      timeout,
      maximumAge,
    });
    return {
      ok: true,
      latitude: pos.coords.latitude,
      longitude: pos.coords.longitude,
      accuracy_meters: Math.max(1, pos.coords.accuracy || 1),
    };
  } catch (firstErr) {
    const code = (firstErr as GeolocationPositionError | null)?.code;

    // Permissão negada explicitamente -> nunca tentar fallback silencioso
    if (code === 1) {
      return {
        ok: false,
        kind: "permission_denied",
        message: PERMISSION_DENIED_MESSAGE,
        canRetry: true,
      };
    }

    // Sinal fraco (code === 2) ou timeout (code === 3) -> tenta fallback de precisão padrão antes de falhar
    if (code === 2 || code === 3) {
      try {
        const fallbackPos = await queryPositionOnce({
          enableHighAccuracy: false,
          timeout,
          maximumAge,
        });
        return {
          ok: true,
          latitude: fallbackPos.coords.latitude,
          longitude: fallbackPos.coords.longitude,
          accuracy_meters: Math.max(1, fallbackPos.coords.accuracy || 1),
        };
      } catch (secondErr) {
        const secondCode = (secondErr as GeolocationPositionError | null)?.code;
        if (secondCode === 1) {
          return {
            ok: false,
            kind: "permission_denied",
            message: PERMISSION_DENIED_MESSAGE,
            canRetry: true,
          };
        }
        return {
          ok: false,
          kind: secondCode === 3 || code === 3 ? "timeout" : "signal_unavailable",
          message: SIGNAL_ERROR_MESSAGE,
          canRetry: true,
        };
      }
    }

    return {
      ok: false,
      kind: "signal_unavailable",
      message: SIGNAL_ERROR_MESSAGE,
      canRetry: true,
    };
  }
}
