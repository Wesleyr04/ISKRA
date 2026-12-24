import * as React from "react";
import type { Metadata } from "next";
import { headers } from "next/headers";
import Link from "next/link";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { QrInteractionClient } from "@/components/dominio/QrInteractionClient";
import { qrCodeParamSchema } from "@/domain/schemas/dominio.schema";
import { detectAutomationOrPrefetch } from "@/lib/dominio/bot-detection";
import { getServerSupabaseEnv } from "@/lib/env";
import { PREVIEW_PUBLIC_ARTWORKS } from "@/repositories/memory/in-memory-circulation.repository";
import { createProductionDominioService } from "@/services/dominio.service";

export const metadata: Metadata = {
  title: "Leitura de QR Code",
  description:
    "Confirme a leitura do QR Code da obra na ISKRA com opção de compartilhar localização para o DOMÍNIO.",
  robots: { index: false, follow: false },
};

function QrUnavailableCard({
  eyebrow,
  title,
  description,
}: {
  eyebrow: string;
  title: string;
  description: string;
}) {
  return (
    <section className="mx-auto max-w-lg rounded-2xl border border-white/15 bg-[#111113] p-6 sm:p-8 space-y-5">
      <p className="font-mono text-[10px] tracking-[0.18em] text-[#D0BD65] uppercase">
        {eyebrow}
      </p>
      <h1 className="font-serif text-3xl text-[#F5F5F7]">{title}</h1>
      <p className="text-sm leading-relaxed text-[#8E8E93]">{description}</p>
      <div className="pt-2">
        <Link
          href="/obras"
          className="inline-flex items-center rounded-lg border border-white/20 bg-[#16161A] px-4 py-2.5 font-mono text-xs text-[#F5F5F7] uppercase transition-colors hover:border-white"
        >
          Ver obras em circulação
        </Link>
      </div>
    </section>
  );
}

/**
 * Etapa 1 da rota `/q/[code]` (v4.6 — Seção 5.2):
 * - Jamais executa `register_qr_scan` em GET, HEAD, prefetch, preview ou bot;
 * - Apenas valida o código, o estado da obra (`published`) e sinais preliminares;
 * - Apresenta a escolha explícita de localização opcional (`QrInteractionClient`),
 *   que dispara `POST /api/qr/[code]/interaction` uma única vez e sempre libera
 *   o acesso para `/obra/[slug]`.
 */
async function QrEntryContent({
  paramsPromise,
}: {
  paramsPromise: Promise<{ code: string }>;
}) {
  await connection();
  const [{ code }, reqHeaders] = await Promise.all([paramsPromise, headers()]);

  const parsedCode = qrCodeParamSchema.safeParse(code);
  if (!parsedCode.success) {
    return (
      <QrUnavailableCard
        eyebrow="QR Code inválido"
        title="Código não reconhecido"
        description="O código informado não corresponde a um QR Code válido da ISKRA."
      />
    );
  }

  const dominioService = createProductionDominioService();
  let artwork = null;

  if (dominioService) {
    const target = await dominioService.getQrTargetPreview(parsedCode.data);
    artwork = target?.artwork ?? null;
  } else {
    artwork =
      PREVIEW_PUBLIC_ARTWORKS.find((art) => art.qr_code === parsedCode.data) ??
      null;
  }

  if (!artwork) {
    return (
      <QrUnavailableCard
        eyebrow="QR Code"
        title="Obra não encontrada"
        description="Não encontramos nenhuma obra ativa vinculada a este QR Code."
      />
    );
  }

  if (artwork.status === "pending") {
    return (
      <QrUnavailableCard
        eyebrow="Em revisão"
        title="Obra aguardando liberação"
        description="Esta obra foi recebida e ainda está em revisão editorial. Ela aparecerá em circulação assim que for publicada."
      />
    );
  }

  if (artwork.status !== "published") {
    return (
      <QrUnavailableCard
        eyebrow="Indisponível"
        title="Obra fora de circulação"
        description="Esta obra não está disponível para visualização pública no momento."
      />
    );
  }

  // Prefetch, previews e bots conhecidos nunca acionam o fluxo de interação
  const automation = detectAutomationOrPrefetch({
    method: "GET",
    headers: reqHeaders,
  });

  if (automation.blocked) {
    return (
      <section className="mx-auto max-w-lg rounded-2xl border border-white/15 bg-[#111113] p-6 sm:p-8 space-y-4">
        <p className="font-mono text-[10px] tracking-[0.18em] text-[#8E8E93] uppercase">
          {artwork.participant.vulgo}
        </p>
        <h1 className="font-serif text-3xl text-[#F5F5F7]">{artwork.title}</h1>
        <p className="font-mono text-xs text-[#8E8E93]">
          {artwork.neighborhood.name} · {artwork.neighborhood.city_name}/
          {artwork.neighborhood.state_code}
        </p>
        <Link
          href={`/obra/${artwork.slug}`}
          className="inline-flex items-center rounded-lg bg-white px-4 py-2.5 font-mono text-xs font-medium text-[#09090B] uppercase"
        >
          Abrir página da obra
        </Link>
      </section>
    );
  }

  const { geolocationTimeoutMs } = getServerSupabaseEnv();

  return (
    <QrInteractionClient
      qrCode={parsedCode.data}
      artwork={artwork}
      geolocationTimeoutMs={geolocationTimeoutMs}
    />
  );
}

export default function QrCodeEntryPage({
  params,
}: {
  params: Promise<{ code: string }>;
}) {
  return (
    <SiteShell>
      <div className="mx-auto w-full max-w-[1280px] px-5 py-8 sm:px-8 lg:px-12 lg:py-12">
        <React.Suspense
          fallback={
            <div className="mx-auto h-96 max-w-lg animate-pulse rounded-2xl bg-[#111113]" />
          }
        >
          <QrEntryContent paramsPromise={params} />
        </React.Suspense>
      </div>
    </SiteShell>
  );
}
