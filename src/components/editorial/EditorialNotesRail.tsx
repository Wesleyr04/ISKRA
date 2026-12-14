import * as React from "react";
import Link from "next/link";
import { Divider } from "@/components/ui";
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
 * Registros breves de caderno pessoal, distintos de `posts` com `format = 'note'`.
 */
export function EditorialNotesRail({
  notes,
  className,
}: EditorialNotesRailProps) {
  return (
    <section
      aria-labelledby="editorial-notes-heading"
      data-home-zone="editorial-notes"
      className={cn("space-y-5", className)}
    >
      <div>
        <Divider label="Notas Editoriais" />
        <h2 id="editorial-notes-heading" className="sr-only">
          Notas Editoriais
        </h2>
        <p className="mt-3 font-sans text-xs leading-relaxed text-muted-foreground">
          Registros breves, observações de bancada e apontamentos curatoriais.
        </p>
      </div>

      <div className="divide-y divide-stone/45">
        {notes.map((note) => {
          const linkHref = note.related_post_slug
            ? `/publicacoes/${note.related_post_slug}`
            : note.related_artwork_slug
              ? `/galeria/${note.related_artwork_slug}`
              : note.related_artist_slug
                ? `/artistas/${note.related_artist_slug}`
                : undefined;

          const linkLabel = note.related_post_slug
            ? "ler publicação relacionada →"
            : note.related_artwork_slug
              ? "ver obra na galeria →"
              : note.related_artist_slug
                ? "ver perfil →"
                : undefined;

          return (
            <article key={note.id} className="py-4 first:pt-0 last:pb-0">
              <div className="flex items-center justify-between gap-2 font-tech text-[10px] tracking-[0.16em] text-muted-foreground uppercase">
                <span>{EDITORIAL_NOTE_KIND_LABELS[note.note_kind]}</span>
                <time dateTime={note.published_at}>
                  {formatShortEditorialDate(note.published_at)}
                </time>
              </div>

              <p className="mt-2 font-sans text-sm leading-[1.65] text-charcoal/90">
                {note.body}
              </p>

              {linkHref && linkLabel ? (
                <Link
                  href={linkHref}
                  className="mt-2 inline-block font-serif text-sm italic text-oxide underline-offset-4 hover:underline"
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
