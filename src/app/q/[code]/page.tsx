import * as React from "react";
import type { Metadata } from "next";
import Link from "next/link";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { QrInteractionClient } from "@/components/dominio/QrInteractionClient";
import { getServerSupabaseEnv } from "@/lib/env";
import { PREVIEW_PUBLIC_ARTWORKS } from "@/repositories/memory/in-memory-circulation.repository";
import { createProductionDominioService } from "@/services/dominio.service";

export const metadata: Metadata = {
  title: "Acesso QR",
  description: "Circulação físico-digital via QR Code na ISKRA.",
};

async function QrEntryContent({
  paramsPromise,
}: {
  paramsPromise: Promise<{ code: string }>;
}) {
  await connection();
  const { code } = await paramsPromise;
  const env = getServerSupabaseEnv();
  const service = createProductionDominioService();

  const found = service
    ? await service.getQrTargetPreview(code)
    : (() => {
        const preview = PREVIEW_PUBLIC_ARTWORKS.find(
          (a) => a.qr_code === code
        );
        return preview ? { artwork: preview } : null;
      })();

  if (!found) {
    return (
      <section className="mx-auto max-w-lg rounded-2xl border border-white/10 bg-[#111113] p-8 text-center space-y-4">
        <p className="font-mono text-[11px] tracking-[0.16em] text-[#8E8E93] uppercase">
          QR Code não encontrado
        </p>
        <h1 className="font-serif text-3xl text-[#F5F5F7]">
          Esta faixa não corresponde a uma obra ativa.
        </h1>
        <Link
          href="/"
          className="inline-flex rounded-full border border-white/20 px-4 py-2 font-mono text-xs text-[#F5F5F7] uppercase hover:border-white"
        >
          Voltar ao início
        </Link>
      </section>
    );
  }

  if (found.artwork.status === "pending") {
    return (
      <section className="mx-auto max-w-lg rounded-2xl border border-[#D0BD65]/35 bg-[#111113] p-8 text-center space-y-4">
        <p className="font-mono text-[11px] tracking-[0.16em] text-[#D0BD65] uppercase">
          Obra em revisão
        </p>
        <h1 className="font-serif text-3xl text-[#F5F5F7]">
          {found.artwork.title}
        </h1>
        <p className="text-sm text-[#8E8E93]">
          Esta obra está aguardando aprovação administrativa. Enquanto estiver
          pendente, acessos a este QR Code não geram pontuação.
        </p>
        <Link
          href="/"
          className="inline-flex rounded-full border border-white/20 px-4 py-2 font-mono text-xs text-[#F5F5F7] uppercase hover:border-white"
        >
          Explorar obras publicadas
        </Link>
      </section>
    );
  }

  if (found.artwork.status !== "published") {
    return (
      <section className="mx-auto max-w-lg rounded-2xl border border-white/10 bg-[#111113] p-8 text-center space-y-4">
        <p className="font-mono text-[11px] tracking-[0.16em] text-[#8E8E93] uppercase">
          Obra indisponível
        </p>
        <h1 className="font-serif text-3xl text-[#F5F5F7]">
          Esta obra não está visível no momento.
        </h1>
        <Link
          href="/"
          className="inline-flex rounded-full border border-white/20 px-4 py-2 font-mono text-xs text-[#F5F5F7] uppercase hover:border-white"
        >
          Voltar ao início
        </Link>
      </section>
    );
  }

  return (
    <QrInteractionClient
      qrCode={code}
      artwork={found.artwork}
      geolocationTimeoutMs={env.geolocationTimeoutMs}
    />
  );
}

/**
 * Rota `/q/[code]` (Seção 5.2):
 * Fluxo em duas etapas — não contabiliza na renderização inicial sem a escolha do visitante.
 */
export default function QrCodePage({
  params,
}: {
  params: Promise<{ code: string }>;
}) {
  return (
    <SiteShell>
      <div className="mx-auto w-full max-w-[1280px] px-5 py-12 sm:px-8">
        <React.Suspense
          fallback={
            <div className="mx-auto h-80 max-w-lg animate-pulse rounded-2xl bg-[#111113]" />
          }
        >
          <QrEntryContent paramsPromise={params} />
        </React.Suspense>
      </div>
    </SiteShell>
  );
}
