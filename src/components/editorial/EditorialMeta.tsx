import * as React from "react";
import { Badge } from "@/components/ui";
import { cn } from "@/lib/utils";

export interface EditorialMetaProps {
  format?: string;
  category?: string;
  author?: string;
  date?: string;
  readingTime?: string;
  className?: string;
}

export function EditorialMeta({
  format,
  category,
  author,
  date,
  readingTime,
  className,
}: EditorialMetaProps) {
  const details = [category, author, date, readingTime].filter(Boolean);

  return (
    <div
      className={cn(
        "flex flex-wrap items-center gap-x-3 gap-y-1.5",
        className
      )}
    >
      {format ? <Badge variant="oxide">{format}</Badge> : null}

      {details.length > 0 ? (
        <div className="flex flex-wrap items-center gap-x-2 gap-y-1 type-meta text-muted-foreground">
          {details.map((item, idx) => (
            <React.Fragment key={`${item}-${idx}`}>
              {idx > 0 ? <span aria-hidden="true">·</span> : null}
              <span>{item}</span>
            </React.Fragment>
          ))}
        </div>
      ) : null}
    </div>
  );
}
