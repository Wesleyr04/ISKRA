import * as React from "react";
import type { VideoFeedItem } from "@/data/dark-feed";

export interface VideoFeedCardProps {
  item: VideoFeedItem;
}

export function VideoFeedCard({ item }: VideoFeedCardProps) {
  return (
    <article
      data-feed-type="video"
      className="overflow-hidden rounded-2xl border border-white/[0.08] bg-[#111113]"
    >
      <div className="relative aspect-video w-full bg-black">
        <video
          src={item.src}
          controls
          muted
          playsInline
          preload="metadata"
          aria-label={item.title}
          className="h-full w-full object-cover"
        />
      </div>

      <div className="space-y-2 p-5 sm:p-6">
        <div className="flex items-center justify-between gap-3 font-mono text-[11px] tracking-[0.12em] text-[#8E8E93] uppercase">
          <span>Vídeo · {item.durationLabel}</span>
          <time>{item.dateLabel}</time>
        </div>
        <h3 className="font-serif text-2xl leading-snug text-[#F5F5F7]">
          {item.title}
        </h3>
        <p className="max-w-2xl font-sans text-sm leading-relaxed text-[#8E8E93]">
          {item.caption}
        </p>
      </div>
    </article>
  );
}
