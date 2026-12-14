import * as React from "react";
import { cn } from "@/lib/utils";

export interface EditorialHeadingProps {
  kicker?: string;
  title: string;
  subtitle?: string;
  as?: "h1" | "h2" | "h3";
  scale?: "display" | "post" | "section";
  className?: string;
}

const TITLE_CLASSES = {
  display: "type-display",
  post: "type-post-title",
  section: "font-serif text-3xl sm:text-4xl leading-[1.12] tracking-[-0.015em]",
} as const;

export function EditorialHeading({
  kicker,
  title,
  subtitle,
  as: Tag = "h2",
  scale = "post",
  className,
}: EditorialHeadingProps) {
  return (
    <header className={cn("space-y-3", className)}>
      {kicker ? (
        <p className="type-meta text-oxide">{kicker}</p>
      ) : null}
      <Tag className={cn(TITLE_CLASSES[scale], "text-charcoal")}>{title}</Tag>
      {subtitle ? (
        <p className="type-subtitle max-w-2xl text-muted-foreground">
          {subtitle}
        </p>
      ) : null}
    </header>
  );
}
