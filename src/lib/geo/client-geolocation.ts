"use client";

export interface GeoPositionResult {
  readonly ok: true;
  readonly latitude: number;
  readonly longitude: number;
  readonly accuracy_meters: number;
}

export type GeoFailureServerReason =
  | "denied"
  | "unavailable"
  | "timeout"
  | "unsupported";

export interface GeoErrorResult {
  readonly ok: false;
  readonly kind:
    | "permission_denied"
    | "signal_unavailable"
    | "timeout"
    | "unsupported"
    | "insecure_context"
    | "policy_blocked";
  readonly serverReason: GeoFailureServerReason;
  readonly message: string;
  readonly canRetry: boolean;
}

export type ClientGeolocationOutcome = GeoPositionResult | GeoErrorResult;

export const PERMISSION_DENIED_MESSAGE =
  "A permissão de localização foi negada no navegador. Libere no ícone de cadeado ao lado do endereço — ou abra este link no Chrome ou Safari se estiver no navegador interno do WhatsApp.";

export const INSECURE_CONTEXT_MESSAGE =
  "A geolocalização exige conexão segura (HTTPS). Você pode continuar sem localização normalmente.";

export const POLICY_BLOCKED_MESSAGE =
  "A localização está temporariamente indisponível por restrição técnica do navegador ou do ambiente atual. Você pode continuar sem localização normalmente.";

export const SIGNAL_ERROR_MESSAGE =
  "Sinal de GPS indisponível no momento. Tente novamente em um local mais aberto ou continue sem localização.";

export const TIMEOUT_GEO_MESSAGE =
  "Tempo esgotado ao buscar o sinal de GPS. Tente novamente ou continue sem localização.";

export const UNSUPPORTED_GEO_MESSAGE =
  "Este navegador não oferece suporte à localização por GPS.";

function isPolicyOrSecureOriginError(message: string | undefined): boolean {
  if (!message) return false;
  return /permissions?\s*policy|feature\s*policy|secure\s*origin|only\s*secure\s*origins|disallowed\s*by\s*permissions/i.test(
    message
  );
}

/**
 * Captura robusta e estritamente síncrona (no gesto do usuário) de localização GPS:
 * - Verifica `window.isSecureContext` antes de invocar o GPS (evitando acusar falsamente "bloqueada" em HTTP);
 * - NUNCA faz `await` nem consulta `navigator.permissions.query(...)` antes de chamar
 *   `navigator.geolocation.getCurrentPosition(...)`, preservando o user gesture no iOS Safari e mobile WebViews;
 * - Usa `enableHighAccuracy: true`, `maximumAge: 0` e `timeout` configurável (`ISKRA_GEOLOCATION_TIMEOUT_MS`);
 * - Classifica honestamente política/origem segura (`unavailable`), permissão negada (`code === 1`),
 *   sinal indisponível (`code === 2`) e timeout (`code === 3`), com fallback `enableHighAccuracy: false`
 *   somente em erro de sinal/timeout (`code === 2` ou `code === 3`).
 */
export function requestDeviceGeolocation(params?: {
  timeoutMs?: number;
}): Promise<ClientGeolocationOutcome> {
  if (typeof window !== "undefined" && window.isSecureContext === false) {
    return Promise.resolve({
      ok: false,
      kind: "insecure_context",
      serverReason: "unavailable",
      message: INSECURE_CONTEXT_MESSAGE,
      canRetry: false,
    });
  }

  if (
    typeof navigator === "undefined" ||
    !("geolocation" in navigator) ||
    typeof navigator.geolocation?.getCurrentPosition !== "function"
  ) {
    return Promise.resolve({
      ok: false,
      kind: "unsupported",
      serverReason: "unsupported",
      message: UNSUPPORTED_GEO_MESSAGE,
      canRetry: false,
    });
  }

  const timeout = params?.timeoutMs ?? 12000;
  const maximumAge = 0;

  return new Promise<ClientGeolocationOutcome>((resolve) => {
    const classifyError = (
      err: GeolocationPositionError | null | undefined
    ): GeoErrorResult => {
      const code = err?.code;
      const rawMessage = err?.message;

      if (isPolicyOrSecureOriginError(rawMessage)) {
        return {
          ok: false,
          kind: "policy_blocked",
          serverReason: "unavailable",
          message: POLICY_BLOCKED_MESSAGE,
          canRetry: false,
        };
      }

      if (code === 1) {
        return {
          ok: false,
          kind: "permission_denied",
          serverReason: "denied",
          message: PERMISSION_DENIED_MESSAGE,
          canRetry: true,
        };
      }

      if (code === 3) {
        return {
          ok: false,
          kind: "timeout",
          serverReason: "timeout",
          message: TIMEOUT_GEO_MESSAGE,
          canRetry: true,
        };
      }

      return {
        ok: false,
        kind: "signal_unavailable",
        serverReason: "unavailable",
        message: SIGNAL_ERROR_MESSAGE,
        canRetry: true,
      };
    };

    const handleSuccess = (pos: GeolocationPosition) => {
      resolve({
        ok: true,
        latitude: pos.coords.latitude,
        longitude: pos.coords.longitude,
        accuracy_meters: Math.max(1, pos.coords.accuracy || 1),
      });
    };

    // Invocação ESTRITAMENTE síncrona dentro do gesto do usuário (zero `await` antes daqui)
    try {
      navigator.geolocation.getCurrentPosition(
        handleSuccess,
        (firstErr) => {
          if (isPolicyOrSecureOriginError(firstErr?.message)) {
            resolve(classifyError(firstErr));
            return;
          }

          // Permissão realmente negada pelo usuário -> não tenta fallback
          if (firstErr?.code === 1) {
            resolve(classifyError(firstErr));
            return;
          }

          // Sinal indisponível (code 2) ou timeout (code 3) -> tenta fallback de precisão padrão
          if (firstErr?.code === 2 || firstErr?.code === 3) {
            try {
              navigator.geolocation.getCurrentPosition(
                handleSuccess,
                (secondErr) => {
                  const classified = classifyError(secondErr);
                  if (
                    secondErr?.code !== 1 &&
                    !isPolicyOrSecureOriginError(secondErr?.message) &&
                    firstErr.code === 3 &&
                    classified.kind !== "timeout"
                  ) {
                    resolve({
                      ok: false,
                      kind: "timeout",
                      serverReason: "timeout",
                      message: TIMEOUT_GEO_MESSAGE,
                      canRetry: true,
                    });
                    return;
                  }
                  resolve(classified);
                },
                {
                  enableHighAccuracy: false,
                  timeout,
                  maximumAge,
                }
              );
            } catch {
              resolve(classifyError(firstErr));
            }
            return;
          }

          resolve(classifyError(firstErr));
        },
        {
          enableHighAccuracy: true,
          timeout,
          maximumAge,
        }
      );
    } catch (syncErr) {
      const msg = syncErr instanceof Error ? syncErr.message : String(syncErr);
      if (isPolicyOrSecureOriginError(msg)) {
        resolve({
          ok: false,
          kind: "policy_blocked",
          serverReason: "unavailable",
          message: POLICY_BLOCKED_MESSAGE,
          canRetry: false,
        });
        return;
      }
      resolve({
        ok: false,
        kind: "signal_unavailable",
        serverReason: "unavailable",
        message: SIGNAL_ERROR_MESSAGE,
        canRetry: true,
      });
    }
  });
}
