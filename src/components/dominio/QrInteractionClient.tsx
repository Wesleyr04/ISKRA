"use client";

import * as React from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { ArrowRight, MapPin, ShieldCheck } from "lucide-react";
import type { PublicArtworkDTO } from "@/domain/types/circulation";
import { formatArtworkLocation } from "@/lib/circulation/location-format";

export interface QrInteractionClientProps {
  qrCode: string;
  artwork: PublicArtworkDTO;
  geolocationTimeoutMs: number;
}

/**
 * Fluxo de geolocalização opcional na rota `/q/[code]` (Seção 5.2):
 * - Explica com clareza que a localização é opcional e não armazena coordenadas precisas;
 * - Solicita GPS apenas após clique explícito do visitante;
 * - Nunca insiste após recusa nem bloqueia a visualização da obra.
 */
export function QrInteractionClient({
  qrCode,
  artwork,
  geolocationTimeoutMs,
}: QrInteractionClientProps) {
  const router = useRouter();
  const [busy, setBusy] = React.useState(false);
  const [statusNote, setStatusNote] = React.useState<string | null>(null);
  const submittedRef = React.useRef(false);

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
        // Nunca bloquear a visualização da obra por erro de contabilização
      } finally {
        router.replace(`/obra/${artwork.slug}`);
      }
    },
    [artwork.slug, qrCode, router]
  );

  const handleShareLocation = () => {
    if (busy || submittedRef.current) return;

    if (
      typeof navigator === "undefined" ||
      !("geolocation" in navigator) ||
      typeof navigator.geolocation.getCurrentPosition !== "function"
    ) {
      setStatusNote(
        "Geolocalização indisponível neste navegador. Continuando com influência geral..."
      );
      void sendInteractionAndNavigate({
        mode: "without_location",
        reason: "unsupported",
      });
      return;
    }

    setBusy(true);
    setStatusNote("Aguardando permissão de localização do dispositivo...");

    navigator.geolocation.getCurrentPosition(
      (pos) => {
        setStatusNote("Identificando território e abrindo a obra...");
        void sendInteractionAndNavigate({
          mode: "with_location",
          latitude: pos.coords.latitude,
          longitude: pos.coords.longitude,
          accuracy_meters: Math.max(1, pos.coords.accuracy || 1),
        });
      },
      (geoErr) => {
        const reason =
          geoErr.code === 1
            ? "denied"
            : geoErr.code === 3
              ? "timeout"
              : "unavailable";
        setStatusNote(
          "Continuando sem localização (influência geral registrada)..."
        );
        void sendInteractionAndNavigate({
          mode: "without_location",
          reason,
        });
      },
      {
        enableHighAccuracy: true,
        timeout: geolocationTimeoutMs,
        maximumAge: 0,
      }
    );
  };

  const handleContinueWithoutLocation = () => {
    if (busy || submittedRef.current) return;
    setStatusNote("Registrando acesso na influência geral...");
    void sendInteractionAndNavigate({
      mode: "without_location",
      reason: "not_requested",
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
              className="size-2 rounded-full"
              style={{ backgroundColor: artwork.participant.accent_color }}
            />
            <span>{artwork.participant.vulgo}</span>
          </p>
          <h1 className="truncate font-serif text-2xl text-[#F5F5F7]">
            {artwork.title}
          </h1>
          <p className="font-mono text-[11px] text-[#8E8E93]">
            Origem:{" "}
            {formatArtworkLocation({
              neighborhoodName: artwork.neighborhood.name,
              neighborhoodSlug: artwork.neighborhood.slug,
              cityName: artwork.neighborhood.city_name,
              stateCode: artwork.neighborhood.state_code,
              includeState: true,
            })}
          </p>
        </div>
      </div>

      <div className="space-y-3 rounded-xl border border-white/[0.08] bg-[#09090B] p-4 text-xs leading-relaxed text-[#8E8E93]">
        <p className="font-medium text-[#F5F5F7]">
          Compartilhar onde esta obra está circulando?
        </p>
        <p>
          A localização é <strong className="text-[#F5F5F7]">opcional</strong>.
          Quando autorizada, ajuda a identificar o bairro, cidade ou estado para
          o mapa do <strong className="text-[#F5F5F7]">DOMÍNIO</strong> e
          desbloqueia a região no seu mapa pessoal.
        </p>
        <p className="inline-flex items-start gap-2 text-[11px] text-[#8E8E93]">
          <ShieldCheck className="mt-0.5 size-3.5 shrink-0 text-[#4ADE80]" aria-hidden="true" />
          <span>
            Privacy-by-Design (LGPD): suas coordenadas precisas são convertidas
            imediatamente em uma zona agregada aproximada (~750 m / bairro ou
            região) e descartadas — nunca salvamos localização exata.
          </span>
        </p>
      </div>

      {statusNote ? (
        <p role="status" className="font-mono text-xs text-[#D0BD65]">
          {statusNote}
        </p>
      ) : null}

      <div className="space-y-3">
        <button
          type="button"
          disabled={busy}
          onClick={handleShareLocation}
          className="flex w-full items-center justify-center gap-2 rounded-xl bg-white px-5 py-3.5 font-mono text-xs font-medium tracking-[0.12em] text-[#09090B] uppercase transition-opacity hover:opacity-90 disabled:opacity-50 cursor-pointer"
        >
          <MapPin className="size-4" aria-hidden="true" />
          <span>Compartilhar localização</span>
        </button>

        <button
          type="button"
          disabled={busy}
          onClick={handleContinueWithoutLocation}
          className="flex w-full items-center justify-center gap-2 rounded-xl border border-white/15 bg-[#16161A] px-5 py-3.5 font-mono text-xs tracking-[0.12em] text-[#F5F5F7] uppercase transition-colors hover:border-white/40 disabled:opacity-50 cursor-pointer"
        >
          <span>Continuar sem localização</span>
          <ArrowRight className="size-3.5" aria-hidden="true" />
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
