import * as React from "react";
import Link from "next/link";
import {
  EDITORIAL_NOTE_KIND_LABELS,
  type EditorialNote,
} from "@/domain/types/iskra";
import { formatShortEditorialDate } from "@/lib/formatters";
import { cn } from "@/lib/utils";

export interface EditorialNotesRailProps {
  notes: readonly EditorialNote[];
  className?: string;
}

/**
 * Área Complementar C — Notas Editoriais (`editorial_notes`).
 * Caderno de registros breves com respiro e hierarquia própria,
 * sem estética de anúncio ou separadores redundantes.
 */
export function EditorialNotesRail({
  notes,
  className,
}: EditorialNotesRailProps) {
  return (
    <section
      aria-labelledby="editorial-notes-heading"
      data-home-zone="editorial-notes"
      className={cn("space-y-6", className)}
    >
      <div className="border-b-2 border-charcoal pb-3">
        <h2
          id="editorial-notes-heading"
          className="font-serif text-3xl leading-none text-charcoal"
        >
          Notas editoriais
        </h2>
        <p className="mt-2 font-sans text-xs leading-relaxed text-muted-foreground">
          Apontamentos de bancada, referências e registros breves.
        </p>
      </div>

      <div className="divide-y divide-stone/80">
        {notes.map((note) => {
          const linkHref = note.related_post_slug
            ? `/publicacoes/${note.related_post_slug}`
            : note.related_artwork_slug
              ? `/galeria/${note.related_artwork_slug}`
              : note.related_artist_slug
                ? `/artistas/${note.related_artist_slug}`
                : undefined;

          const linkLabel = note.related_post_slug
            ? "ler publicação →"
            : note.related_artwork_slug
              ? "ver obra na galeria →"
              : note.related_artist_slug
                ? "ver perfil →"
                : undefined;

          return (
            <article key={note.id} className="py-5 first:pt-1 last:pb-0">
              <div className="flex items-center justify-between gap-2 font-tech text-[10px] font-medium tracking-[0.15em] uppercase">
                <span className="text-oxide">
                  {EDITORIAL_NOTE_KIND_LABELS[note.note_kind]}
                </span>
                <time
                  dateTime={note.published_at}
                  className="text-muted-foreground"
                >
                  {formatShortEditorialDate(note.published_at)}
                </time>
              </div>

              <p className="mt-2.5 font-sans text-sm leading-[1.68] text-charcoal/90">
                {note.body}
              </p>

              {linkHref && linkLabel ? (
                <Link
                  href={linkHref}
                  className="mt-2.5 inline-block font-serif text-base italic text-oxide underline-offset-4 hover:text-charcoal hover:underline"
                >
                  {linkLabel}
                </Link>
              ) : null}
            </article>
          );
        })}
      </div>
    </section>
  );
}
