import * as React from "react";
import { cn } from "@/lib/utils";

export interface EditorialQuoteProps {
  quote: string;
  attribution?: string;
  className?: string;
}

export function EditorialQuote({
  quote,
  attribution,
  className,
}: EditorialQuoteProps) {
  return (
    <blockquote
      className={cn(
        "border-l-2 border-oxide py-1 pl-6 sm:pl-8",
        className
      )}
    >
      <p className="font-serif text-2xl sm:text-3xl italic leading-[1.35] text-charcoal">
        “{quote}”
      </p>
      {attribution ? (
        <footer className="mt-3 type-meta text-muted-foreground">
          — {attribution}
        </footer>
      ) : null}
    </blockquote>
  );
}
