import * as React from "react";
import Link from "next/link";
import { connection } from "next/server";
import { ArrowRight, Flame, MapPin, Play } from "lucide-react";
import { SiteShell } from "@/components/layout";
import { listPublicArtworks } from "@/services/circulation.service";
import { listDiarioPosts } from "@/services/diario.service";

function formatShortDate(iso: string): string {
  const parsed = Date.parse(iso);
  if (!Number.isFinite(parsed)) return "";
  return new Intl.DateTimeFormat("pt-BR", {
    day: "2-digit",
    month: "short",
    year: "numeric",
  }).format(new Date(parsed));
}

const DIARIO_CARD_BASE_CLASS =
  "flex w-[285px] min-w-[270px] max-w-[300px] flex-shrink-0 snap-start flex-col justify-between border border-white/10 bg-white/[0.02] p-6 transition hover:border-white/25 md:w-auto md:min-w-0 md:max-w-none md:p-7";

function PrintsHighlightCard() {
  return (
    <article
      aria-label="Prints disponíveis"
      className={DIARIO_CARD_BASE_CLASS}
    >
      <div className="space-y-3">
        <p className="font-mono text-[10px] uppercase tracking-[0.2em] text-[#ff4d2e]">
          Acervo impresso
        </p>
        <h3 className="font-serif text-3xl font-normal leading-tight tracking-tight text-white">
          Prints disponíveis
        </h3>
        <p className="text-sm leading-relaxed text-white/65">
          Obras selecionadas do acervo — de origem física ou digital —
          disponíveis em formato impresso.
        </p>
      </div>

      <div className="mt-8 pt-4 border-t border-white/[0.08]">
        <Link
          href="/prints"
          className="inline-flex items-center gap-2 text-xs font-medium uppercase tracking-widest text-white transition hover:text-[#ff4d2e]"
        >
          <span>Ver prints à venda →</span>
        </Link>
      </div>
    </article>
  );
}

async function HomeDiarioSection() {
  await connection();
  const { posts } = await listDiarioPosts(2);

  return (
    <div className="-mx-5 flex gap-4 overflow-x-auto snap-x snap-mandatory px-5 pb-4 md:mx-0 md:grid md:grid-cols-3 md:gap-6 md:overflow-visible md:px-0 md:pb-0">
      <PrintsHighlightCard />

      {posts.length === 0 ? (
        <article className={`${DIARIO_CARD_BASE_CLASS} md:col-span-2`}>
          <div className="space-y-2.5">
            <p className="font-mono text-[10px] uppercase tracking-[0.2em] text-white/45">
              Diário editorial
            </p>
            <h3 className="text-xl font-light leading-snug text-white md:text-2xl">
              Nenhum registro no diário ainda.
            </h3>
            <p className="max-w-lg text-sm leading-relaxed text-white/55">
              Registros de processo, vídeos e notas editoriais publicados no
              arquivo aparecerão lado a lado neste fluxo.
            </p>
          </div>

          <div className="mt-8 flex flex-wrap items-center gap-4 border-t border-white/[0.08] pt-4">
            <Link
              href="/enviar"
              className="inline-flex items-center gap-2 border border-white/20 px-4 py-2 text-[11px] uppercase tracking-widest text-white transition hover:border-[#ff4d2e] hover:text-[#ff4d2e]"
            >
              <span>Publicar obra</span>
              <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
            </Link>
            <Link
              href="/obras"
              className="inline-flex items-center gap-1.5 text-[11px] uppercase tracking-widest text-white/60 transition hover:text-white"
            >
              <span>Explorar obras</span>
            </Link>
          </div>
        </article>
      ) : (
        posts.map((post, idx) => (
          <article
            key={post.id}
            className={`${DIARIO_CARD_BASE_CLASS}${
              posts.length === 1 && idx === 0 ? " md:col-span-2" : ""
            }`}
          >
            <div>
              {post.tipo === "VIDEO" ? (
                <div className="relative mb-5 flex aspect-video w-full items-center justify-center overflow-hidden border border-white/10 bg-black/50">
                  {post.midia_url ? (
                    <video
                      src={post.midia_url}
                      controls
                      preload="metadata"
                      playsInline
                      className="h-full w-full object-cover"
                    />
                  ) : (
                    <span className="flex h-10 w-10 items-center justify-center rounded-full border border-white/30 text-white transition hover:border-[#ff4d2e] hover:text-[#ff4d2e]">
                      <Play
                        className="h-4 w-4 fill-current"
                        aria-hidden="true"
                      />
                    </span>
                  )}
                </div>
              ) : null}

              <div className="flex flex-wrap items-center gap-2 font-mono text-[10px] uppercase tracking-widest text-white/50">
                <span
                  className={
                    post.tipo === "VIDEO" ? "text-[#ff4d2e]" : "text-white/80"
                  }
                >
                  {post.tipo}
                </span>
                <span>•</span>
                <span>{post.autor}</span>
                {post.created_at ? (
                  <>
                    <span>•</span>
                    <span>{formatShortDate(post.created_at)}</span>
                  </>
                ) : null}
              </div>

              <h3 className="mt-3 text-xl font-light leading-snug text-white">
                {post.titulo}
              </h3>

              {post.resumo ? (
                <p className="mt-3 text-sm leading-relaxed text-white/60">
                  {post.resumo}
                </p>
              ) : null}
            </div>

            <div className="mt-8 border-t border-white/[0.08] pt-4">
              <Link
                href="/explorar"
                className="inline-flex items-center gap-2 text-xs uppercase tracking-widest text-[#ff4d2e] hover:underline"
              >
                <span>Explorar arquivo</span>
                <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
              </Link>
            </div>
          </article>
        ))
      )}
    </div>
  );
}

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
    <div className="-mx-5 flex gap-4 overflow-x-auto snap-x snap-mandatory px-5 pb-4 md:mx-0 md:grid md:grid-cols-4 md:gap-5 md:overflow-visible md:px-0 md:pb-0">
      {artworks.map((obra) => {
        const cover = obra.images[0];
        const totalSparks = obra.sparks?.total_sparks ?? 0;
        const hasPrint = obra.print?.available === true;

        return (
          <article
            key={obra.id}
            className="group flex w-[248px] min-w-[240px] max-w-[260px] flex-shrink-0 snap-start flex-col border border-white/10 bg-white/[0.02] p-3.5 transition hover:border-white/30 md:w-auto md:min-w-0 md:max-w-none"
          >
            <Link
              href={`/obra/${obra.slug}`}
              className="relative mb-3.5 block aspect-[4/5] w-full overflow-hidden bg-white/5"
            >
              {cover ? (
                // eslint-disable-next-line @next/next/no-img-element
                <img
                  src={cover.url}
                  alt={obra.title}
                  className="absolute inset-0 h-full w-full object-cover transition-transform duration-500 group-hover:scale-[1.03]"
                />
              ) : null}
            </Link>
            <div className="flex items-start justify-between gap-2">
              <div className="min-w-0">
                <Link href={`/obra/${obra.slug}`} className="block">
                  <h3 className="truncate text-sm font-medium text-white group-hover:text-[#ff4d2e]">
                    {obra.title}
                  </h3>
                </Link>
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
            {hasPrint ? (
              <div className="mt-3 border-t border-white/[0.08] pt-2.5">
                <Link
                  href="/prints"
                  className="inline-flex items-center font-mono text-[10px] uppercase tracking-[0.14em] text-[#f4f1ea]/75 transition hover:text-[#ff4d2e]"
                >
                  Print disponível
                </Link>
              </div>
            ) : null}
          </article>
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
        <section className="py-12 md:py-24">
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

        {/* 2. DIÁRIO / FEED — Conectado ao Supabase real, com estado vazio editorial sem mocks */}
        <section className="py-12 md:py-20">
          <div className="mb-8 flex items-end justify-between md:mb-10">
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

          <React.Suspense
            fallback={
              <div className="h-32 animate-pulse border border-white/10 bg-white/[0.02]" />
            }
          >
            <HomeDiarioSection />
          </React.Suspense>
        </section>

        <hr className="border-white/10" />

        {/* 3. OBRAS EM CIRCULAÇÃO — Carrossel horizontal 4:5 conectado ao Supabase real */}
        <section className="py-12 md:py-20">
          <div className="mb-8 flex items-end justify-between md:mb-10">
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
        <section className="py-12 md:py-20">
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
