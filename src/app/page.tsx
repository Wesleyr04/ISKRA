import * as React from "react";
import Link from "next/link";
import { connection } from "next/server";
import { ArrowRight, Flame, MapPin, Play } from "lucide-react";
import { SiteShell } from "@/components/layout";
import { listPublicArtworks } from "@/services/circulation.service";

const FEED_ITEMS = [
  {
    id: "1",
    tipo: "VIDEO",
    titulo: "Colagem no asfalto: registro de processo na região central",
    autor: "KORA",
    resumo:
      "Bastidores da impressão em papel jornal e aplicação dos QR Codes em pontos de passagem.",
    duracao: "01:42",
  },
  {
    id: "2",
    tipo: "TEXTO",
    titulo: "Por que a rua ainda precisa de silêncio e espaço vazio",
    autor: "NILO",
    resumo:
      "Uma nota rápida sobre excesso de informação visual e o papel de intervenções que deixam o olho respirar.",
    duracao: "3 min",
  },
] as const;

async function HomeLiveArtworksSection() {
  await connection();
  const { artworks } = await listPublicArtworks({ limit: 8 });

  if (artworks.length === 0) {
    return (
      <div className="border border-white/10 bg-white/[0.02] p-8 md:p-10">
        <p className="text-lg font-light text-white">
          Ainda não há obras publicadas em circulação.
        </p>
        <p className="mt-2 max-w-md text-sm leading-relaxed text-white/60">
          Envie a primeira obra com vulgo, PIN e QR Code permanente para iniciar
          o arquivo vivo.
        </p>
        <Link
          href="/enviar"
          className="mt-6 inline-flex items-center gap-2 text-xs uppercase tracking-widest text-[#ff4d2e] hover:underline"
        >
          <span>Publicar primeira obra</span>
          <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
        </Link>
      </div>
    );
  }

  return (
    <div className="-mx-5 flex gap-5 overflow-x-auto px-5 pb-4 md:mx-0 md:grid md:grid-cols-4 md:overflow-visible md:px-0 md:pb-0">
      {artworks.map((obra) => {
        const cover = obra.images[0];
        const totalSparks = obra.sparks?.total_sparks ?? 0;

        return (
          <Link
            key={obra.id}
            href={`/obra/${obra.slug}`}
            className="group min-w-[240px] flex-shrink-0 border border-white/10 bg-white/[0.02] p-4 transition hover:border-white/30 md:min-w-0"
          >
            <div className="mb-4 aspect-[4/5] w-full overflow-hidden bg-white/5">
              {cover ? (
                // eslint-disable-next-line @next/next/no-img-element
                <img
                  src={cover.url}
                  alt={obra.title}
                  className="h-full w-full object-cover transition-transform duration-500 group-hover:scale-[1.03]"
                />
              ) : null}
            </div>
            <div className="flex items-start justify-between gap-2">
              <div className="min-w-0">
                <h3 className="truncate text-sm font-medium text-white group-hover:text-[#ff4d2e]">
                  {obra.title}
                </h3>
                <p className="mt-1 truncate font-mono text-[11px] uppercase tracking-wider text-white/50">
                  {obra.participant.vulgo} · {obra.neighborhood.name}
                </p>
              </div>
              <span
                aria-label={`${totalSparks} faíscas`}
                className="inline-flex shrink-0 items-center gap-1 font-mono text-[11px] text-white/60"
              >
                <Flame
                  className="h-3 w-3 text-[#ff4d2e]"
                  aria-hidden="true"
                />
                {totalSparks}
              </span>
            </div>
          </Link>
        );
      })}
    </div>
  );
}

export default function HomePage() {
  return (
    <SiteShell>
      <div className="mx-auto max-w-6xl px-5 md:px-8">
        {/* 1. HERO EDITORIAL — Muito respiro, zero poluição */}
        <section className="py-16 md:py-28">
          <p className="mb-4 font-mono text-[11px] uppercase tracking-[0.25em] text-[#ff4d2e]">
            Arquivo vivo · Edição atual
          </p>
          <h1 className="max-w-3xl text-4xl font-light leading-[1.1] tracking-tight text-white md:text-6xl">
            Arte que circula na rua e respira na tela.
          </h1>
          <p className="mt-6 max-w-xl text-base leading-relaxed text-white/60 md:text-lg">
            O Iskra conecta obras físicas, registros em vídeo, textos e artistas
            independentes sem cadastro tradicional — usando vulgo, PIN e QR
            Codes espalhados pelo território.
          </p>

          <div className="mt-10 flex flex-wrap gap-4">
            <Link
              href="/obras"
              className="inline-flex items-center gap-2 bg-white px-6 py-3 text-xs font-medium uppercase tracking-widest text-black transition hover:bg-[#ff4d2e] hover:text-white"
            >
              <span>Explorar Obras</span>
              <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
            </Link>
            <Link
              href="/dominio"
              className="inline-flex items-center gap-2 border border-white/20 px-6 py-3 text-xs font-medium uppercase tracking-widest text-white transition hover:border-white"
            >
              Abrir Mapa (Domínio)
            </Link>
          </div>
        </section>

        <hr className="border-white/10" />

        {/* 2. FEED EDITORIAL — Espaço para vídeos, ensaios e bastidores */}
        <section className="py-14 md:py-20">
          <div className="mb-10 flex items-end justify-between">
            <div>
              <p className="font-mono text-[11px] uppercase tracking-[0.2em] text-white/40">
                Diário / Feed
              </p>
              <h2 className="mt-2 text-2xl font-light text-white md:text-3xl">
                Processos, vídeos e notas
              </h2>
            </div>
            <Link
              href="/explorar"
              className="hidden text-xs uppercase tracking-widest text-white/60 transition hover:text-white sm:inline-block"
            >
              Ver tudo →
            </Link>
          </div>

          <div className="grid gap-8 md:grid-cols-12">
            {/* Card Destaque (maior) */}
            <article className="group flex flex-col justify-between border border-white/10 bg-white/[0.02] p-6 transition hover:border-white/25 md:col-span-7 md:p-8">
              <div>
                <div className="mb-8 flex aspect-video w-full items-center justify-center border border-white/10 bg-black/50">
                  <span className="flex h-12 w-12 items-center justify-center rounded-full border border-white/30 text-white transition group-hover:scale-105 group-hover:border-[#ff4d2e] group-hover:text-[#ff4d2e]">
                    <Play className="h-5 w-5 fill-current" aria-hidden="true" />
                  </span>
                </div>
                <div className="flex items-center gap-3 font-mono text-[10px] uppercase tracking-widest text-white/50">
                  <span className="text-[#ff4d2e]">{FEED_ITEMS[0].tipo}</span>
                  <span>•</span>
                  <span>{FEED_ITEMS[0].autor}</span>
                  <span>•</span>
                  <span>{FEED_ITEMS[0].duracao}</span>
                </div>
                <h3 className="mt-3 text-xl font-light leading-snug text-white md:text-2xl">
                  {FEED_ITEMS[0].titulo}
                </h3>
                <p className="mt-3 text-sm leading-relaxed text-white/60">
                  {FEED_ITEMS[0].resumo}
                </p>
              </div>
            </article>

            {/* Card Lateral (texto / ensaio) */}
            <article className="flex flex-col justify-between border border-white/10 bg-white/[0.02] p-6 transition hover:border-white/25 md:col-span-5 md:p-8">
              <div>
                <div className="flex items-center gap-3 font-mono text-[10px] uppercase tracking-widest text-white/50">
                  <span className="text-white/80">{FEED_ITEMS[1].tipo}</span>
                  <span>•</span>
                  <span>{FEED_ITEMS[1].autor}</span>
                  <span>•</span>
                  <span>{FEED_ITEMS[1].duracao}</span>
                </div>
                <h3 className="mt-5 text-2xl font-light leading-snug text-white">
                  {FEED_ITEMS[1].titulo}
                </h3>
                <p className="mt-4 text-sm leading-relaxed text-white/60">
                  {FEED_ITEMS[1].resumo}
                </p>
              </div>

              <Link
                href="/explorar"
                className="mt-10 inline-flex items-center gap-2 text-xs uppercase tracking-widest text-[#ff4d2e] hover:underline"
              >
                <span>Ler nota completa</span>
                <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
              </Link>
            </article>
          </div>
        </section>

        <hr className="border-white/10" />

        {/* 3. OBRAS EM CIRCULAÇÃO — Carrossel horizontal conectado ao Supabase real */}
        <section className="py-14 md:py-20">
          <div className="mb-10 flex items-end justify-between">
            <div>
              <p className="font-mono text-[11px] uppercase tracking-[0.2em] text-white/40">
                Galeria
              </p>
              <h2 className="mt-2 text-2xl font-light text-white md:text-3xl">
                Obras em circulação
              </h2>
            </div>
            <Link
              href="/obras"
              className="text-xs uppercase tracking-widest text-white/60 transition hover:text-white"
            >
              Todas →
            </Link>
          </div>

          <React.Suspense
            fallback={
              <div className="grid gap-5 md:grid-cols-4">
                {[0, 1, 2, 3].map((i) => (
                  <div
                    key={i}
                    className="h-72 animate-pulse border border-white/10 bg-white/[0.02]"
                  />
                ))}
              </div>
            }
          >
            <HomeLiveArtworksSection />
          </React.Suspense>
        </section>

        <hr className="border-white/10" />

        {/* 4. ENTRADA PRO DOMÍNIO — Separado do resto, sem dominar a Home */}
        <section className="py-14 md:py-20">
          <div className="flex flex-col justify-between gap-8 border border-white/10 bg-white/[0.02] p-8 md:flex-row md:items-center md:p-12">
            <div className="max-w-lg">
              <div className="mb-3 inline-flex items-center gap-2 font-mono text-[11px] uppercase tracking-[0.2em] text-[#ff4d2e]">
                <MapPin className="h-3.5 w-3.5" aria-hidden="true" />
                <span>Disputa Mensal</span>
              </div>
              <h2 className="text-2xl font-light text-white md:text-3xl">
                DOMÍNIO: acompanhe o território
              </h2>
              <p className="mt-3 text-sm leading-relaxed text-white/60">
                A camada competitiva do Iskra agora vive em seu próprio espaço.
                Abra o mapa para ver quais regiões estão ativas e como cada obra
                soma presença no mês.
              </p>
            </div>

            <Link
              href="/dominio"
              className="inline-flex shrink-0 items-center justify-center gap-2 border border-[#ff4d2e] px-6 py-3 text-xs font-medium uppercase tracking-widest text-[#ff4d2e] transition hover:bg-[#ff4d2e] hover:text-white"
            >
              <span>Entrar no mapa</span>
              <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
            </Link>
          </div>
        </section>
      </div>
    </SiteShell>
  );
}
