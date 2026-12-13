import * as React from "react";
import { FEED_POSTS, type FeedPost } from "@/lib/feed";
import { cn } from "@/lib/utils";

const POST_TYPE_LABELS: Record<FeedPost["type"], string> = {
  aviso: "AVISO",
  video: "BASTIDORES",
  bastidores: "COMUNICADO",
};

export interface StudioFeedProps {
  posts?: readonly FeedPost[];
  className?: string;
}

export function StudioFeed({
  posts = FEED_POSTS,
  className,
}: StudioFeedProps) {
  return (
    <aside
      aria-label="Feed do ateliê"
      className={cn(
        "flex h-full w-full flex-col bg-[#F4F1EA] text-[#141413]",
        className
      )}
    >
      {/* Cabeçalho fixo no topo da coluna com linha inferior seca de 1px */}
      <div className="flex h-12 shrink-0 items-center justify-between border-b border-[#141413]/15 px-6">
        <h2 className="font-mono text-[11px] font-medium tracking-[0.22em] text-[#141413] uppercase">
          FEED / ATELIÊ
        </h2>
        <span className="font-mono text-[11px] tracking-[0.16em] text-[#141413]/50 uppercase tabular-nums">
          {String(posts.length).padStart(2, "0")} REGISTROS
        </span>
      </div>

      {/* Posts separados apenas por linhas horizontais de 1px, scroll interno sem scrollbar visível */}
      <div className="flex-1 divide-y divide-[#141413]/15 overflow-y-auto scroll-smooth [&::-webkit-scrollbar]:hidden [-ms-overflow-style:none] [scrollbar-width:none]">
        {posts.map((post) => {
          const isVideo =
            post.mediaUrl &&
            (post.mediaType === "video" || post.type === "video");
          const isImage = post.mediaUrl && post.mediaType === "image";

          return (
            <article key={post.id} className="px-6 py-5">
              {/* Data e categoria em texto seco (sem pílula ou fundo) */}
              <div className="flex items-center gap-2 font-mono text-[11px] tracking-wider text-[#141413]/55 uppercase">
                <time className="tabular-nums">{post.date}</time>
                <span aria-hidden="true">/</span>
                <span>{POST_TYPE_LABELS[post.type]}</span>
              </div>

              <h3 className="mt-2 text-[15px] font-semibold leading-snug tracking-tight text-[#141413]">
                {post.title}
              </h3>

              <p className="mt-1.5 text-xs leading-relaxed text-[#141413]/72">
                {post.content}
              </p>

              {isVideo ? (
                <div className="mt-3.5 w-full overflow-hidden rounded-none border border-[#141413]/15 bg-[#E7E1D5]">
                  <video
                    src={post.mediaUrl}
                    autoPlay
                    muted
                    loop
                    playsInline
                    preload="metadata"
                    aria-label={post.title}
                    className="aspect-[16/10] w-full rounded-none object-cover block"
                  />
                </div>
              ) : null}

              {isImage ? (
                <div className="mt-3.5 w-full overflow-hidden rounded-none border border-[#141413]/15 bg-[#E7E1D5]">
                  <img
                    src={post.mediaUrl}
                    alt={post.title}
                    loading="lazy"
                    className="aspect-[16/10] w-full rounded-none object-cover block"
                  />
                </div>
              ) : null}
            </article>
          );
        })}
      </div>
    </aside>
  );
}
