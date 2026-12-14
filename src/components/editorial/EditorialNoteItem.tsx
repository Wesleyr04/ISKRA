import * as React from "react";
import { cn } from "@/lib/utils";

export interface EditorialNoteItemProps {
  kind: string;
  date: string;
  body: string;
  referenceLabel?: string;
  className?: string;
}

/**
 * Componente de apresentação para registros breves de `editorial_notes`
 * (área complementar secundária da homepage).
 * Projetado como anotação de caderno pessoal, nunca como card promocional.
 */
export function EditorialNoteItem({
  kind,
  date,
  body,
  referenceLabel,
  className,
}: EditorialNoteItemProps) {
  return (
    <article
      className={cn(
        "border-b border-stone/45 py-4 first:pt-0 last:border-b-0",
        className
      )}
    >
      <div className="flex items-center justify-between gap-3 font-tech text-[10px] tracking-[0.16em] text-muted-foreground uppercase">
        <span>{kind}</span>
        <time>{date}</time>
      </div>

      <p className="mt-2 font-sans text-sm leading-relaxed text-charcoal/90">
        {body}
      </p>

      {referenceLabel ? (
        <p className="mt-2 font-serif text-sm italic text-oxide">
          {referenceLabel}
        </p>
      ) : null}
    </article>
  );
}
