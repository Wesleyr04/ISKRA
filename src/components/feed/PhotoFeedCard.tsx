import * as React from "react";
import Image from "next/image";
import type { PhotoFeedItem } from "@/data/dark-feed";

export interface PhotoFeedCardProps {
  item: PhotoFeedItem;
}

export function PhotoFeedCard({ item }: PhotoFeedCardProps) {
  return (
    <article
      data-feed-type="photo"
      className="overflow-hidden rounded-2xl border border-white/[0.08] bg-[#111113]"
    >
      <div className="relative aspect-[16/10] w-full bg-black">
        <Image
          src={item.src}
          alt={item.alt}
          fill
          sizes="(max-width: 768px) 100vw, 896px"
          className="artwork-surface object-cover"
        />
      </div>

      <div className="space-y-1.5 p-5 sm:p-6">
        <div className="flex items-center justify-between gap-3 font-mono text-[11px] tracking-[0.12em] text-[#8E8E93] uppercase">
          <span>Foto · {item.location}</span>
          <time>{item.dateLabel}</time>
        </div>
        <h3 className="font-serif text-2xl text-[#F5F5F7]">{item.title}</h3>
        <p className="max-w-2xl font-sans text-sm leading-relaxed text-[#8E8E93]">
          {item.caption}
        </p>
      </div>
    </article>
  );
}
