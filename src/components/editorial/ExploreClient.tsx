"use client";

import * as React from "react";
import Link from "next/link";
import { useSearchParams } from "next/navigation";
import { ArrowUpRight, Search, X } from "lucide-react";
import { ArtworkFrame, Badge, Divider } from "@/components/ui";
import { EditorialMeta } from "@/components/editorial/EditorialMeta";
import {
  POST_FORMAT_LABELS,
  REFERENCE_TYPE_LABELS,
  type Artist,
  type Category,
  type Collection,
  type CulturalProject,
  type CulturalReference,
  type Exhibition,
  type Post,
  type PostFormat,
  type Tag,
} from "@/domain/types/iskra";
import { formatEditorialDate } from "@/lib/formatters";
import { cn } from "@/lib/utils";

export interface ExploreClientProps {
  posts: readonly Post[];
  artists: readonly Artist[];
  projects: readonly CulturalProject[];
  exhibitions: readonly Exhibition[];
  collections: readonly Collection[];
  references: readonly CulturalReference[];
  categories: readonly Category[];
  tags: readonly Tag[];
}

type ExploreTab =
  | "all"
  | "posts"
  | "artists"
  | "projects"
  | "exhibitions"
  | "collections"
  | "references";

const TAB_LABELS: Record<ExploreTab, string> = {
  all: "Tudo",
  posts: "Publicações",
  artists: "Artistas",
  projects: "Projetos",
  exhibitions: "Exposições",
  collections: "Coleções",
  references: "Referências",
};

const PAGE_STEP = 5;

function normalize(value: string): string {
  return value
    .normalize("NFD")
    .replace(/\p{Diacritic}/gu, "")
    .toLowerCase();
}

export function ExploreClient({
  posts,
  artists,
  projects,
  exhibitions,
  collections,
  references,
  categories,
  tags,
}: ExploreClientProps) {
  const searchParams = useSearchParams();

  const initialSection = (searchParams.get("section") as ExploreTab) || "all";
  const initialTag = searchParams.get("tag") ?? "";
  const initialCategory = searchParams.get("category") ?? "";
  const initialFormat = (searchParams.get("format") as PostFormat) || "";
  const initialQuery = searchParams.get("q") ?? "";

  const [query, setQuery] = React.useState(initialQuery);
  const [section, setSection] = React.useState<ExploreTab>(
    Object.keys(TAB_LABELS).includes(initialSection) ? initialSection : "all"
  );
  const [selectedFormat, setSelectedFormat] = React.useState<"" | PostFormat>(
    initialFormat
  );
  const [selectedCategory, setSelectedCategory] = React.useState(initialCategory);
  const [selectedTag, setSelectedTag] = React.useState(initialTag);
  const [sortBy, setSortBy] = React.useState<"recent" | "oldest" | "alpha">(
    "recent"
  );
  const [visibleCount, setVisibleCount] = React.useState(PAGE_STEP);

  const qNorm = normalize(query.trim());

  const matches = React.useCallback(
    (...fields: Array<string | undefined>) => {
      if (!qNorm) return true;
      return fields.some((f) => (f ? normalize(f).includes(qNorm) : false));
    },
    [qNorm]
  );

  const filteredPosts = React.useMemo(() => {
    const list = posts.filter((post) => {
      if (selectedFormat && post.format !== selectedFormat) return false;
      if (selectedCategory && post.category.slug !== selectedCategory) return false;
      if (selectedTag && !post.tags.some((t) => t.slug === selectedTag)) {
        return false;
      }
      return matches(
        post.title,
        post.subtitle,
        post.excerpt,
        post.category.name,
        ...post.tags.map((t) => t.name)
      );
    });

    return [...list].sort((a, b) => {
      if (sortBy === "oldest") return a.published_at.localeCompare(b.published_at);
      if (sortBy === "alpha") return a.title.localeCompare(b.title, "pt-BR");
      return b.published_at.localeCompare(a.published_at);
    });
  }, [posts, selectedFormat, selectedCategory, selectedTag, sortBy, matches]);

  const filteredArtists = React.useMemo(
    () =>
      artists.filter((a) =>
        matches(a.name, a.discipline, a.location, a.short_bio)
      ),
    [artists, matches]
  );

  const filteredProjects = React.useMemo(
    () =>
      projects.filter((p) =>
        matches(p.title, p.subtitle, p.summary, p.discipline)
      ),
    [projects, matches]
  );

  const filteredExhibitions = React.useMemo(
    () =>
      exhibitions.filter((e) =>
        matches(e.title, e.venue, e.city, e.summary)
      ),
    [exhibitions, matches]
  );

  const filteredCollections = React.useMemo(
    () =>
      collections.filter((c) =>
        matches(c.title, c.subtitle, c.description)
      ),
    [collections, matches]
  );

  const filteredReferences = React.useMemo(
    () =>
      references.filter((r) => {
        if (selectedCategory && r.category_slug !== selectedCategory) return false;
        return matches(r.title, r.creator_name, r.curatorial_note);
      }),
    [references, selectedCategory, matches]
  );

  const hasActiveFilters = Boolean(
    query.trim() ||
      selectedFormat ||
      selectedCategory ||
      selectedTag ||
      section !== "all"
  );

  const resetFilters = () => {
    setQuery("");
    setSection("all");
    setSelectedFormat("");
    setSelectedCategory("");
    setSelectedTag("");
    setSortBy("recent");
    setVisibleCount(PAGE_STEP);
  };

  const showPosts = section === "all" || section === "posts";
  const showArtists = section === "all" || section === "artists";
  const showProjects = section === "all" || section === "projects";
  const showExhibitions = section === "all" || section === "exhibitions";
  const showCollections = section === "all" || section === "collections";
  const showReferences = section === "all" || section === "references";

  return (
    <div className="space-y-12">
      {/* Barra de busca, abas e filtros */}
      <div className="space-y-6 border border-stone/55 bg-surface-elevated p-5 sm:p-7">
        <div className="grid gap-4 lg:grid-cols-12">
          <div className="relative lg:col-span-6">
            <label htmlFor="explore-search" className="sr-only">
              Buscar no universo ISKRA
            </label>
            <Search
              className="pointer-events-none absolute top-1/2 left-3.5 size-4 -translate-y-1/2 text-muted-foreground"
              aria-hidden="true"
            />
            <input
              id="explore-search"
              type="search"
              value={query}
              onChange={(event) => {
                setQuery(event.target.value);
                setVisibleCount(PAGE_STEP);
              }}
              placeholder="Buscar publicações, artistas, projetos, referências..."
              className="h-11 w-full border border-stone bg-paper pr-4 pl-10 font-sans text-sm text-charcoal placeholder:text-muted-foreground/75 focus:border-charcoal focus:outline-none"
            />
          </div>

          <div className="lg:col-span-3">
            <label htmlFor="explore-category" className="sr-only">
              Filtrar por categoria cultural
            </label>
            <select
              id="explore-category"
              value={selectedCategory}
              onChange={(event) => setSelectedCategory(event.target.value)}
              className="h-11 w-full border border-stone bg-paper px-3 font-sans text-sm text-charcoal focus:border-charcoal focus:outline-none"
            >
              <option value="">Todas as categorias</option>
              {categories.map((cat) => (
                <option key={cat.id} value={cat.slug}>
                  {cat.name}
                </option>
              ))}
            </select>
          </div>

          <div className="lg:col-span-3">
            <label htmlFor="explore-sort" className="sr-only">
              Ordenação
            </label>
            <select
              id="explore-sort"
              value={sortBy}
              onChange={(event) =>
                setSortBy(event.target.value as "recent" | "oldest" | "alpha")
              }
              className="h-11 w-full border border-stone bg-paper px-3 font-sans text-sm text-charcoal focus:border-charcoal focus:outline-none"
            >
              <option value="recent">Mais recentes</option>
              <option value="oldest">Mais antigas</option>
              <option value="alpha">Ordem alfabética</option>
            </select>
          </div>
        </div>

        {/* Dimensões exploráveis */}
        <div className="flex flex-wrap gap-2">
          {(Object.keys(TAB_LABELS) as ExploreTab[]).map((tab) => {
            const active = section === tab;
            return (
              <button
                key={tab}
                type="button"
                onClick={() => setSection(tab)}
                className={cn(
                  "border px-3 py-1.5 font-tech text-[11px] font-medium tracking-[0.14em] uppercase transition-colors cursor-pointer",
                  active
                    ? "border-charcoal bg-charcoal text-paper"
                    : "border-stone/65 bg-paper text-muted-foreground hover:border-charcoal hover:text-charcoal"
                )}
              >
                {TAB_LABELS[tab]}
              </button>
            );
          })}
        </div>

        {/* Filtros de formato e tags */}
        <div className="flex flex-wrap items-center gap-x-6 gap-y-3 border-t border-stone/40 pt-4">
          <div className="flex flex-wrap items-center gap-1.5">
            <span className="mr-1 font-tech text-[10px] tracking-[0.16em] text-muted-foreground uppercase">
              Formato:
            </span>
            {(Object.keys(POST_FORMAT_LABELS) as PostFormat[]).map((fmt) => {
              const active = selectedFormat === fmt;
              return (
                <button
                  key={fmt}
                  type="button"
                  onClick={() =>
                    setSelectedFormat((prev) => (prev === fmt ? "" : fmt))
                  }
                  className={cn(
                    "px-2 py-1 font-tech text-[10px] tracking-[0.12em] uppercase transition-colors cursor-pointer",
                    active
                      ? "bg-oxide text-paper"
                      : "text-muted-foreground hover:text-charcoal"
                  )}
                >
                  {POST_FORMAT_LABELS[fmt]}
                </button>
              );
            })}
          </div>

          <div className="flex flex-wrap items-center gap-1.5">
            <span className="mr-1 font-tech text-[10px] tracking-[0.16em] text-muted-foreground uppercase">
              Tags:
            </span>
            {tags.map((tag) => {
              const active = selectedTag === tag.slug;
              return (
                <button
                  key={tag.id}
                  type="button"
                  onClick={() =>
                    setSelectedTag((prev) => (prev === tag.slug ? "" : tag.slug))
                  }
                  className={cn(
                    "px-2 py-0.5 font-tech text-[10px] tracking-[0.12em] uppercase transition-colors cursor-pointer",
                    active
                      ? "bg-charcoal text-paper"
                      : "text-muted-foreground hover:text-charcoal"
                  )}
                >
                  #{tag.name}
                </button>
              );
            })}
          </div>

          {hasActiveFilters ? (
            <button
              type="button"
              onClick={resetFilters}
              className="ml-auto inline-flex items-center gap-1 font-tech text-[10px] tracking-[0.14em] text-oxide uppercase hover:underline cursor-pointer"
            >
              <X className="size-3" aria-hidden="true" />
              <span>Limpar filtros</span>
            </button>
          ) : null}
        </div>
      </div>

      {/* PUBLICAÇÕES */}
      {showPosts ? (
        <section className="space-y-6">
          <Divider label={`Publicações (${filteredPosts.length})`} />

          {filteredPosts.length > 0 ? (
            <>
              <div className="divide-y divide-stone/45">
                {filteredPosts.slice(0, visibleCount).map((post) => (
                  <article
                    key={post.id}
                    className="grid gap-5 py-7 first:pt-0 sm:grid-cols-12 sm:items-baseline"
                  >
                    <div className="sm:col-span-3">
                      <Badge variant="oxide">
                        {POST_FORMAT_LABELS[post.format]}
                      </Badge>
                      <p className="mt-2 font-tech text-[11px] tracking-[0.12em] text-muted-foreground uppercase">
                        {formatEditorialDate(post.published_at)} ·{" "}
                        {post.reading_time_minutes} min
                      </p>
                      <p className="mt-1 font-sans text-xs text-muted-foreground">
                        {post.category.name}
                      </p>
                    </div>

                    <div className="space-y-2.5 sm:col-span-9">
                      <h2 className="font-serif text-3xl leading-snug text-charcoal">
                        <Link
                          href={`/publicacoes/${post.slug}`}
                          className="underline-offset-4 hover:underline"
                        >
                          {post.title}
                        </Link>
                      </h2>
                      <p className="max-w-2xl font-sans text-sm leading-relaxed text-muted-foreground">
                        {post.excerpt}
                      </p>
                      <Link
                        href={`/publicacoes/${post.slug}`}
                        className="inline-flex items-center gap-1 font-tech text-[11px] tracking-[0.14em] text-charcoal uppercase hover:text-oxide"
                      >
                        <span>Ler publicação</span>
                        <ArrowUpRight className="size-3.5" aria-hidden="true" />
                      </Link>
                    </div>
                  </article>
                ))}
              </div>

              {filteredPosts.length > visibleCount ? (
                <div className="pt-2">
                  <button
                    type="button"
                    onClick={() => setVisibleCount((c) => c + PAGE_STEP)}
                    className="border border-charcoal px-5 py-2.5 font-tech text-[11px] font-medium tracking-[0.16em] text-charcoal uppercase transition-colors hover:bg-charcoal hover:text-paper cursor-pointer"
                  >
                    Carregar mais publicações
                  </button>
                </div>
              ) : null}
            </>
          ) : (
            <p className="font-sans text-sm text-muted-foreground">
              Nenhuma publicação encontrada para os filtros aplicados.
            </p>
          )}
        </section>
      ) : null}

      {/* ARTISTAS E PROJETOS */}
      {showArtists || showProjects ? (
        <div className="grid gap-12 lg:grid-cols-2">
          {showArtists ? (
            <section className="space-y-6">
              <Divider label={`Artistas (${filteredArtists.length})`} />
              <div className="space-y-5">
                {filteredArtists.map((artist) => (
                  <article
                    key={artist.id}
                    className="border border-stone/50 bg-surface-elevated p-5 space-y-2.5"
                  >
                    <p className="type-meta text-oxide">
                      {artist.discipline} · {artist.location}
                    </p>
                    <h3 className="font-serif text-2xl text-charcoal">
                      <Link
                        href={`/artistas/${artist.slug}`}
                        className="underline-offset-4 hover:underline"
                      >
                        {artist.name}
                      </Link>
                    </h3>
                    <p className="font-sans text-sm leading-relaxed text-muted-foreground">
                      {artist.short_bio}
                    </p>
                  </article>
                ))}
              </div>
            </section>
          ) : null}

          {showProjects ? (
            <section className="space-y-6">
              <Divider label={`Projetos (${filteredProjects.length})`} />
              <div className="space-y-5">
                {filteredProjects.map((project) => (
                  <article
                    key={project.id}
                    className="border border-stone/50 bg-surface-elevated p-5 space-y-2.5"
                  >
                    <p className="type-meta text-muted-foreground">
                      {project.year} · {project.discipline}
                    </p>
                    <h3 className="font-serif text-2xl text-charcoal">
                      <Link
                        href={`/projetos/${project.slug}`}
                        className="underline-offset-4 hover:underline"
                      >
                        {project.title}
                      </Link>
                    </h3>
                    <p className="font-sans text-sm leading-relaxed text-muted-foreground">
                      {project.summary}
                    </p>
                  </article>
                ))}
              </div>
            </section>
          ) : null}
        </div>
      ) : null}

      {/* EXPOSIÇÕES E COLEÇÕES */}
      {showExhibitions || showCollections ? (
        <div className="grid gap-12 lg:grid-cols-2">
          {showExhibitions ? (
            <section className="space-y-6">
              <Divider label={`Exposições (${filteredExhibitions.length})`} />
              {filteredExhibitions.map((exh) => (
                <article
                  key={exh.id}
                  className="border border-stone/50 bg-surface-elevated p-5 space-y-3"
                >
                  <EditorialMeta format="Exposição" date={exh.period_label} />
                  <h3 className="font-serif text-2xl text-charcoal">
                    {exh.title}
                  </h3>
                  <p className="font-tech text-[11px] tracking-[0.12em] text-muted-foreground uppercase">
                    {exh.venue} · {exh.city}
                  </p>
                  <p className="font-sans text-sm leading-relaxed text-muted-foreground">
                    {exh.summary}
                  </p>
                </article>
              ))}
            </section>
          ) : null}

          {showCollections ? (
            <section className="space-y-6">
              <Divider label={`Coleções da Galeria (${filteredCollections.length})`} />
              <div className="space-y-5">
                {filteredCollections.map((col) => (
                  <article
                    key={col.id}
                    className="grid gap-4 border border-stone/50 bg-surface-elevated p-5 sm:grid-cols-12 sm:items-center"
                  >
                    <div className="sm:col-span-4">
                      <ArtworkFrame
                        src={col.cover_media.src}
                        alt={col.cover_media.alt}
                        aspect="square"
                        fit="contain"
                      />
                    </div>
                    <div className="space-y-2 sm:col-span-8">
                      <p className="type-meta text-oxide">
                        Coleção · {col.year}
                      </p>
                      <h3 className="font-serif text-2xl text-charcoal">
                        <Link
                          href={`/galeria?collection=${col.slug}`}
                          className="underline-offset-4 hover:underline"
                        >
                          {col.title}
                        </Link>
                      </h3>
                      <p className="font-sans text-sm leading-relaxed text-muted-foreground">
                        {col.description}
                      </p>
                    </div>
                  </article>
                ))}
              </div>
            </section>
          ) : null}
        </div>
      ) : null}

      {/* REFERÊNCIAS CULTURAIS */}
      {showReferences ? (
        <section className="space-y-6">
          <Divider label={`Referências & Arquivo (${filteredReferences.length})`} />
          <div className="grid gap-6 md:grid-cols-2">
            {filteredReferences.map((ref) => (
              <article
                key={ref.id}
                className="border-t border-stone/60 pt-4 space-y-2"
              >
                <p className="type-meta text-muted-foreground">
                  {REFERENCE_TYPE_LABELS[ref.reference_type]} · {ref.year}
                </p>
                <h3 className="font-serif text-2xl text-charcoal">
                  {ref.title}
                </h3>
                <p className="font-sans text-xs text-oxide">{ref.creator_name}</p>
                <p className="font-sans text-sm leading-relaxed text-muted-foreground">
                  {ref.curatorial_note}
                </p>
              </article>
            ))}
          </div>
        </section>
      ) : null}
    </div>
  );
}
