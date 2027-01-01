"use client";

import * as React from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { ArrowRight, MapPin, RefreshCw, ShieldCheck } from "lucide-react";
import type { PublicArtworkDTO } from "@/domain/types/circulation";
import { formatArtworkLocation } from "@/lib/circulation/location-format";
import {
  DEFAULT_URBAN_GEO_MAX_AGE_MS,
  inspectGeolocationPermissionState,
  requestDeviceGeolocation,
  type GeoFailureServerReason,
  type GeolocationPermissionStatus,
} from "@/lib/geo/client-geolocation";

export interface QrInteractionClientProps {
  qrCode: string;
  artwork: PublicArtworkDTO;
  geolocationTimeoutMs: number;
}

/**
 * Fluxo de geolocalização opcional na rota `/q/[code]`:
 * - Solicita GPS apenas após clique explícito do visitante;
 * - NUNCA avança automaticamente para "sem localização" se o GPS falhar ou estiver bloqueado:
 *   diferencia permissão bloqueada (code 1) de sinal fraco/tempo esgotado (code 2/3) e oferece
 *   "Tentar novamente";
 * - O fluxo sem localização só ocorre quando o visitante clica explicitamente em
 *   "Continuar sem localização".
 */
export function QrInteractionClient({
  qrCode,
  artwork,
  geolocationTimeoutMs,
}: QrInteractionClientProps) {
  const router = useRouter();
  const [busy, setBusy] = React.useState(false);
  const [statusNote, setStatusNote] = React.useState<string | null>(null);
  const [geoError, setGeoError] = React.useState<{
    message: string;
    canRetry: boolean;
    reason: GeoFailureServerReason;
  } | null>(null);
  const [permissionHint, setPermissionHint] =
    React.useState<GeolocationPermissionStatus | null>(null);
  const submittedRef = React.useRef(false);

  // Diagnóstico passivo e não-bloqueante do estado de permissão (sem nunca chamar getCurrentPosition no mount)
  React.useEffect(() => {
    let active = true;
    void inspectGeolocationPermissionState().then((state) => {
      if (active) setPermissionHint(state);
    });
    return () => {
      active = false;
    };
  }, []);

  const sendInteractionAndNavigate = React.useCallback(
    async (
      payload:
        | {
            mode: "with_location";
            latitude: number;
            longitude: number;
            accuracy_meters: number;
          }
        | {
            mode: "without_location";
            reason:
              | "denied"
              | "unavailable"
              | "timeout"
              | "unsupported"
              | "not_requested";
          }
    ) => {
      if (submittedRef.current) return;
      submittedRef.current = true;
      setBusy(true);

      try {
        await fetch(`/api/qr/${encodeURIComponent(qrCode)}/interaction`, {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          cache: "no-store",
          body: JSON.stringify(payload),
        });
      } catch {
        // Nunca bloquear a abertura da obra por falha de rede na contabilização
      } finally {
        router.replace(`/obra/${artwork.slug}`);
      }
    },
    [artwork.slug, qrCode, router]
  );

  // Invoca getCurrentPosition sincronamente dentro do onClick (zero `await` antes da chamada!)
  const handleShareLocation = () => {
    if (busy || submittedRef.current) return;

    setGeoError(null);
    setBusy(true);
    setStatusNote("Buscando sua localização...");

    const geoPromise = requestDeviceGeolocation({
      timeoutMs: geolocationTimeoutMs,
      maximumAgeMs: DEFAULT_URBAN_GEO_MAX_AGE_MS,
    });

    void geoPromise.then(async (outcome) => {
      if (outcome.ok) {
        setPermissionHint("granted");
        setStatusNote("Localização confirmada. Abrindo a obra...");
        await sendInteractionAndNavigate({
          mode: "with_location",
          latitude: outcome.latitude,
          longitude: outcome.longitude,
          accuracy_meters: outcome.accuracy_meters,
        });
        return;
      }

      if (outcome.permissionState) {
        setPermissionHint(outcome.permissionState);
      }
      // Em qualquer falha: nunca bloquear a obra nem avançar à força — mostra erro honesto e mantém "Continuar sem localização" registrando influência geral
      setStatusNote(null);
      setGeoError({
        message: outcome.message,
        canRetry: outcome.canRetry,
        reason: outcome.serverReason,
      });
      setBusy(false);
    });
  };

  const handleContinueWithoutLocation = () => {
    if (busy || submittedRef.current) return;
    const reason = geoError?.reason ?? "not_requested";
    setGeoError(null);
    setStatusNote("Abrindo a obra...");
    void sendInteractionAndNavigate({
      mode: "without_location",
      reason,
    });
  };

  const cover = artwork.images[0];

  return (
    <section className="mx-auto mb-4 max-w-lg rounded-2xl border border-white/15 bg-[#111113] p-6 sm:p-8 space-y-6">
      <div className="flex items-center gap-4">
        {cover ? (
          // eslint-disable-next-line @next/next/no-img-element
          <img
            src={cover.url}
            alt={artwork.title}
            className="size-16 shrink-0 rounded-xl border border-white/10 object-cover"
          />
        ) : null}

        <div className="min-w-0 space-y-1">
          <p className="inline-flex items-center gap-1.5 font-mono text-[11px] text-[#8E8E93]">
            <span
              aria-hidden="true"
              className="size-2 shrink-0 rounded-full"
              style={{ backgroundColor: artwork.participant.accent_color }}
            />
            <span className="truncate">{artwork.participant.vulgo}</span>
          </p>
          <h1 className="truncate font-serif text-2xl text-[#F5F5F7]">
            {artwork.title}
          </h1>
          <p className="inline-flex items-center gap-1.5 font-mono text-[11px] text-[#8E8E93]">
            <MapPin className="size-3 shrink-0" aria-hidden="true" />
            <span>
              {formatArtworkLocation({
                neighborhoodName: artwork.neighborhood.name,
                neighborhoodSlug: artwork.neighborhood.slug,
                cityName: artwork.neighborhood.city_name,
                stateCode: artwork.neighborhood.state_code,
                includeState: true,
              })}
            </span>
          </p>
        </div>
      </div>

      <div className="space-y-3 rounded-xl border border-white/[0.08] bg-[#09090B] p-4 text-xs leading-relaxed text-[#8E8E93]">
        <p className="font-medium text-[#F5F5F7]">
          Registre por onde este sinal passou.
        </p>
        <p>
          Compartilhar sua localização marca este território na propagação da
          obra no <strong className="text-[#F5F5F7]">DOMÍNIO</strong> e
          desbloqueia a região no seu mapa.
        </p>
        <p className="inline-flex items-start gap-2 text-[11px] text-[#8E8E93]">
          <ShieldCheck
            className="mt-0.5 size-3.5 shrink-0 text-[#4ADE80]"
            aria-hidden="true"
          />
          <span>
            Sua localização exata nunca é salva — apenas a região aproximada
            (~750 m).
          </span>
        </p>
      </div>

      {statusNote ? (
        <p role="status" className="font-mono text-xs text-[#D0BD65]">
          {statusNote}
        </p>
      ) : null}

      {permissionHint === "denied" && !geoError ? (
        <div
          role="note"
          className="rounded-xl border border-amber-400/35 bg-amber-500/10 p-3 text-xs leading-relaxed text-[#F5F5F7]"
        >
          A localização está marcada como bloqueada neste navegador. Libere no
          ícone de cadeado ao lado do endereço antes de tentar novamente, ou
          siga sem localização.
        </div>
      ) : null}

      {geoError ? (
        <div
          role="alert"
          className="rounded-xl border border-red-500/40 bg-red-500/10 p-3.5 space-y-2.5"
        >
          <p className="text-xs leading-relaxed text-[#F5F5F7]">
            {geoError.message}
          </p>
          {geoError.canRetry ? (
            <button
              type="button"
              disabled={busy}
              onClick={() => void handleShareLocation()}
              className="inline-flex items-center gap-1.5 rounded-lg border border-white/25 bg-[#09090B] px-3 py-1.5 font-mono text-[11px] text-[#F5F5F7] uppercase transition-colors hover:border-white disabled:opacity-50 cursor-pointer"
            >
              <RefreshCw className="size-3.5" aria-hidden="true" />
              <span>Tentar novamente</span>
            </button>
          ) : null}
        </div>
      ) : null}

      <div className="space-y-3">
        <button
          type="button"
          disabled={busy}
          onClick={() => void handleShareLocation()}
          className="flex w-full items-center justify-center gap-2 rounded-xl bg-white px-5 py-3.5 font-mono text-xs font-medium tracking-[0.12em] text-[#09090B] uppercase transition-opacity hover:opacity-90 disabled:opacity-50 cursor-pointer"
        >
          <MapPin className="size-4 shrink-0" aria-hidden="true" />
          <span>Compartilhar localização</span>
        </button>

        <button
          type="button"
          disabled={busy}
          onClick={handleContinueWithoutLocation}
          className="flex w-full items-center justify-center gap-2 rounded-xl border border-white/15 bg-[#16161A] px-5 py-3.5 font-mono text-xs tracking-[0.12em] text-[#F5F5F7] uppercase transition-colors hover:border-white/40 disabled:opacity-50 cursor-pointer"
        >
          <span>Continuar sem localização</span>
          <ArrowRight className="size-3.5 shrink-0" aria-hidden="true" />
        </button>
      </div>

      <div className="border-t border-white/[0.06] pt-3 text-center">
        <Link
          href={`/obra/${artwork.slug}`}
          className="font-mono text-[11px] text-[#8E8E93] underline underline-offset-4 hover:text-[#F5F5F7]"
        >
          Abrir página da obra diretamente
        </Link>
      </div>
    </section>
  );
}
