import * as React from "react";
import Link from "next/link";
import { ArrowUpRight } from "lucide-react";
import type { TextFeedItem } from "@/data/dark-feed";

export interface TextFeedCardProps {
  item: TextFeedItem;
}

export function TextFeedCard({ item }: TextFeedCardProps) {
  return (
    <article
      data-feed-type="text"
      className="rounded-2xl border border-white/[0.08] bg-[#111113] p-6 transition-colors hover:border-white/[0.16] sm:p-7"
    >
      <div className="flex flex-wrap items-center justify-between gap-2 font-mono text-[11px] tracking-[0.12em] text-[#8E8E93] uppercase">
        <span>{item.category}</span>
        <div className="flex items-center gap-2.5">
          {item.readingTime ? <span>{item.readingTime}</span> : null}
          <time>{item.dateLabel}</time>
        </div>
      </div>

      <h3 className="mt-3 max-w-2xl font-serif text-2xl leading-snug text-[#F5F5F7] sm:text-3xl">
        {item.href ? (
          <Link
            href={item.href}
            className="decoration-white/35 underline-offset-4 hover:text-white hover:underline"
          >
            {item.title}
          </Link>
        ) : (
          item.title
        )}
      </h3>

      <p className="mt-3 max-w-2xl font-sans text-[15px] leading-[1.72] text-[#F5F5F7]/80">
        {item.body}
      </p>

      {item.href ? (
        <Link
          href={item.href}
          className="mt-4 inline-flex items-center gap-1.5 font-mono text-[11px] tracking-[0.14em] text-white/85 uppercase transition-colors hover:text-white"
        >
          <span>
            {item.source === "editorial_note"
              ? "Abrir referência"
              : "Ler na íntegra"}
          </span>
          <ArrowUpRight className="size-3.5" aria-hidden="true" />
        </Link>
      ) : null}
    </article>
  );
}
