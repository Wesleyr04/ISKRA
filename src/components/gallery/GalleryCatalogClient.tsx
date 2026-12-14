"use client";

import * as React from "react";
import Link from "next/link";
import { useSearchParams } from "next/navigation";
import { Search, X } from "lucide-react";
import { ArtworkFrame, Badge, Divider } from "@/components/ui";
import type { Artwork, Collection } from "@/domain/types/iskra";
import { formatPriceBRLFromCents } from "@/lib/formatters";
import { cn } from "@/lib/utils";

export interface GalleryCatalogClientProps {
  collections: readonly Collection[];
  artworks: readonly Artwork[];
}

function normalize(value: string): string {
  return value
    .normalize("NFD")
    .replace(/\p{Diacritic}/gu, "")
    .toLowerCase();
}

function getMinPriceCents(artwork: Artwork): number | null {
  const prices = artwork.variants
    .filter((v) => v.is_active)
    .map((v) => v.price_cents);
  return prices.length > 0 ? Math.min(...prices) : null;
}

export function GalleryCatalogClient({
  collections,
  artworks,
}: GalleryCatalogClientProps) {
  const searchParams = useSearchParams();
  const initialCollection = searchParams.get("collection") ?? "";

  const [query, setQuery] = React.useState("");
  const [selectedCollection, setSelectedCollection] =
    React.useState(initialCollection);
  const [availability, setAvailability] = React.useState<
    "all" | "available" | "archive"
  >("all");
  const [edition, setEdition] = React.useState<
    "all" | "limited" | "unique" | "open"
  >("all");

  const collectionMap = React.useMemo(() => {
    const map: Record<string, Collection> = {};
    for (const c of collections) map[c.slug] = c;
    return map;
  }, [collections]);

  const qNorm = normalize(query.trim());

  const filteredArtworks = React.useMemo(() => {
    return artworks.filter((artwork) => {
      if (selectedCollection && artwork.collection_slug !== selectedCollection) {
        return false;
      }
      if (availability === "available" && !artwork.is_available) return false;
      if (availability === "archive" && artwork.is_available) return false;
      if (edition !== "all" && artwork.edition_type !== edition) return false;

      if (qNorm) {
        const haystacks = [
          artwork.title,
          artwork.subtitle,
          artwork.technique,
          artwork.year,
          collectionMap[artwork.collection_slug]?.title ?? "",
        ];
        return haystacks.some((h) => normalize(h).includes(qNorm));
      }
      return true;
    });
  }, [
    artworks,
    selectedCollection,
    availability,
    edition,
    qNorm,
    collectionMap,
  ]);

  const hasFilters = Boolean(
    query.trim() ||
      selectedCollection ||
      availability !== "all" ||
      edition !== "all"
  );

  const resetFilters = () => {
    setQuery("");
    setSelectedCollection("");
    setAvailability("all");
    setEdition("all");
  };

  return (
    <div className="space-y-12">
      {/* Navegação por coleções autorais */}
      <section aria-label="Coleções da galeria" className="space-y-5">
        <Divider label="Coleções Autorais" />
        <div className="grid gap-5 md:grid-cols-2">
          {collections.map((collection) => {
            const active = selectedCollection === collection.slug;
            return (
              <button
                key={collection.id}
                type="button"
                onClick={() =>
                  setSelectedCollection((prev) =>
                    prev === collection.slug ? "" : collection.slug
                  )
                }
                aria-pressed={active}
                className={cn(
                  "flex flex-col justify-between border p-6 text-left transition-colors cursor-pointer",
                  active
                    ? "border-charcoal bg-surface"
                    : "border-stone/55 bg-surface-elevated hover:border-charcoal"
                )}
              >
                <div className="flex items-center justify-between gap-2">
                  <span className="type-meta text-oxide">
                    Coleção · {collection.year}
                  </span>
                  {active ? (
                    <Badge variant="dark">Selecionada</Badge>
                  ) : null}
                </div>
                <h2 className="mt-3 font-serif text-3xl text-charcoal">
                  {collection.title}
                </h2>
                <p className="mt-2 font-sans text-sm leading-relaxed text-muted-foreground">
                  {collection.description}
                </p>
              </button>
            );
          })}
        </div>
      </section>

      {/* Busca e filtros do catálogo */}
      <div className="grid gap-4 border border-stone/55 bg-surface-elevated p-5 lg:grid-cols-12">
        <div className="relative lg:col-span-5">
          <label htmlFor="gallery-search" className="sr-only">
            Buscar obras na galeria
          </label>
          <Search
            className="pointer-events-none absolute top-1/2 left-3.5 size-4 -translate-y-1/2 text-muted-foreground"
            aria-hidden="true"
          />
          <input
            id="gallery-search"
            type="search"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Buscar por título, técnica ou ano..."
            className="h-11 w-full border border-stone bg-paper pr-4 pl-10 font-sans text-sm text-charcoal placeholder:text-muted-foreground/75 focus:border-charcoal focus:outline-none"
          />
        </div>

        <div className="lg:col-span-3">
          <label htmlFor="gallery-availability" className="sr-only">
            Disponibilidade
          </label>
          <select
            id="gallery-availability"
            value={availability}
            onChange={(e) =>
              setAvailability(e.target.value as "all" | "available" | "archive")
            }
            className="h-11 w-full border border-stone bg-paper px-3 font-sans text-sm text-charcoal focus:border-charcoal focus:outline-none"
          >
            <option value="all">Todas as disponibilidades</option>
            <option value="available">Disponíveis para aquisição</option>
            <option value="archive">Acervo / Prova única</option>
          </select>
        </div>

        <div className="lg:col-span-3">
          <label htmlFor="gallery-edition" className="sr-only">
            Tipo de edição
          </label>
          <select
            id="gallery-edition"
            value={edition}
            onChange={(e) =>
              setEdition(
                e.target.value as "all" | "limited" | "unique" | "open"
              )
            }
            className="h-11 w-full border border-stone bg-paper px-3 font-sans text-sm text-charcoal focus:border-charcoal focus:outline-none"
          >
            <option value="all">Todos os tipos de edição</option>
            <option value="limited">Edição limitada</option>
            <option value="unique">Prova única</option>
            <option value="open">Edição aberta</option>
          </select>
        </div>

        <div className="flex items-center justify-end lg:col-span-1">
          {hasFilters ? (
            <button
              type="button"
              onClick={resetFilters}
              aria-label="Limpar filtros da galeria"
              className="inline-flex items-center gap-1 font-tech text-[10px] tracking-[0.14em] text-oxide uppercase hover:underline cursor-pointer"
            >
              <X className="size-3.5" aria-hidden="true" />
              <span>Limpar</span>
            </button>
          ) : null}
        </div>
      </div>

      {/* Grade de obras com amplo respiro e fidelidade cromática */}
      <section aria-label="Catálogo de obras" className="space-y-6">
        <Divider label={`Obras (${filteredArtworks.length})`} />

        {filteredArtworks.length > 0 ? (
          <div className="grid gap-x-10 gap-y-14 md:grid-cols-2">
            {filteredArtworks.map((artwork) => {
              const col = collectionMap[artwork.collection_slug];
              const minPrice = getMinPriceCents(artwork);
              const totalStock = artwork.variants.reduce(
                (sum, v) => sum + v.stock_quantity,
                0
              );

              return (
                <article key={artwork.id} className="space-y-4">
                  <Link href={`/galeria/${artwork.slug}`} className="block">
                    <ArtworkFrame
                      src={artwork.primary_media.src}
                      alt={artwork.primary_media.alt}
                      aspect="editorial"
                      fit="contain"
                    />
                  </Link>

                  <div className="space-y-2 pt-1">
                    <div className="flex flex-wrap items-center justify-between gap-2">
                      <span className="type-meta text-muted-foreground">
                        {col?.title ?? "Galeria ISKRA"} · {artwork.year}
                      </span>

                      {artwork.is_available ? (
                        <Badge variant="spark">
                          {artwork.edition_type === "limited" &&
                          artwork.edition_total
                            ? `Edição de ${artwork.edition_total}`
                            : "Disponível"}
                        </Badge>
                      ) : (
                        <Badge variant="default">Acervo particular</Badge>
                      )}
                    </div>

                    <h3 className="font-serif text-3xl leading-snug text-charcoal">
                      <Link
                        href={`/galeria/${artwork.slug}`}
                        className="decoration-stone underline-offset-4 hover:underline"
                      >
                        {artwork.title}
                      </Link>
                    </h3>

                    <p className="font-sans text-sm leading-relaxed text-muted-foreground">
                      {artwork.subtitle}
                    </p>

                    <div className="flex flex-wrap items-baseline justify-between gap-3 border-t border-stone/40 pt-3">
                      <div className="font-tech text-xs tracking-[0.1em] text-charcoal">
                        {artwork.is_available && minPrice !== null ? (
                          <span>
                            {artwork.variants.length > 1 ? "A partir de " : ""}
                            {formatPriceBRLFromCents(minPrice)}
                          </span>
                        ) : (
                          <span className="text-muted-foreground">
                            Registro permanente de arquivo
                          </span>
                        )}
                      </div>

                      <div className="flex items-center gap-4">
                        {artwork.is_available ? (
                          <span className="font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
                            {artwork.variants.length}{" "}
                            {artwork.variants.length === 1
                              ? "formato"
                              : "formatos"}{" "}
                            · {totalStock} disp.
                          </span>
                        ) : null}

                        <Link
                          href={`/galeria/${artwork.slug}`}
                          className="font-tech text-[11px] font-medium tracking-[0.14em] text-oxide uppercase underline-offset-4 hover:underline"
                        >
                          Ver obra e contexto →
                        </Link>
                      </div>
                    </div>
                  </div>
                </article>
              );
            })}
          </div>
        ) : (
          <p className="font-sans text-sm text-muted-foreground">
            Nenhuma obra corresponde aos filtros selecionados.
          </p>
        )}
      </section>
    </div>
  );
}
