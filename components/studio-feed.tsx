import * as React from "react";
import { FEED_POSTS, type FeedPost } from "@/lib/feed";
import { cn } from "@/lib/utils";

const POST_TYPE_LABELS: Record<FeedPost["type"], string> = {
  aviso: "AVISO",
  video: "BASTIDORES · VÍDEO",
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
      aria-label="Diário e comunicados do ateliê"
      className={cn(
        "flex w-full flex-col rounded-2xl border border-border/90 bg-card/60 p-4 backdrop-blur-md shadow-[0_14px_34px_-18px_rgba(26,25,23,0.12)] sm:p-5 lg:max-h-[calc(100vh-7.5rem)]",
        className
      )}
    >
      {/* Cabeçalho discreto do painel */}
      <div className="mb-3.5 flex shrink-0 items-center justify-between gap-3 border-b border-border/80 pb-2.5">
        <h2 className="font-mono text-[11px] font-medium tracking-[0.22em] text-foreground uppercase">
          DIÁRIO / FEED
        </h2>

        <span className="inline-flex items-center gap-1.5 font-mono text-[11px] text-muted-foreground">
          <span
            aria-hidden="true"
            className="size-1.5 rounded-full bg-emerald-700/85 animate-pulse motion-reduce:animate-none"
          />
          <span>Ateliê aberto</span>
        </span>
      </div>

      {/* Lista vertical limpa com scrollbar oculta */}
      <div className="flex flex-1 flex-col gap-3 overflow-y-auto scroll-smooth [&::-webkit-scrollbar]:hidden [-ms-overflow-style:none] [scrollbar-width:none]">
        {posts.map((post) => {
          const isVideo =
            post.mediaUrl &&
            (post.mediaType === "video" || post.type === "video");
          const isImage = post.mediaUrl && post.mediaType === "image";

          return (
            <article
              key={post.id}
              className="shrink-0 rounded-xl border border-border/80 bg-background/65 p-3 transition-colors hover:bg-background/90"
            >
              <div className="mb-2 flex items-center justify-between gap-2">
                <span
                  className={cn(
                    "inline-flex items-center rounded-full px-2 py-0.5 font-mono text-[10px] tracking-[0.16em] uppercase",
                    post.type === "aviso"
                      ? "bg-primary text-primary-foreground"
                      : "border border-border bg-secondary/75 text-muted-foreground"
                  )}
                >
                  {POST_TYPE_LABELS[post.type]}
                </span>

                <time className="font-mono text-[11px] tracking-[0.14em] text-muted-foreground uppercase tabular-nums">
                  {post.date}
                </time>
              </div>

              {isVideo ? (
                <div className="mb-2.5 overflow-hidden rounded-lg border border-black/10 bg-muted">
                  <video
                    src={post.mediaUrl}
                    autoPlay
                    muted
                    loop
                    playsInline
                    preload="metadata"
                    aria-label={post.title}
                    className="aspect-[16/10] w-full rounded-lg object-cover"
                  />
                </div>
              ) : null}

              {isImage ? (
                <div className="mb-2.5 overflow-hidden rounded-lg border border-black/10 bg-muted">
                  <img
                    src={post.mediaUrl}
                    alt={post.title}
                    loading="lazy"
                    className="aspect-[16/10] w-full rounded-lg object-cover"
                  />
                </div>
              ) : null}

              <h3 className="text-sm font-medium leading-snug tracking-tight text-foreground">
                {post.title}
              </h3>

              <p className="mt-1 text-xs leading-relaxed text-muted-foreground">
                {post.content}
              </p>
            </article>
          );
        })}
      </div>
    </aside>
  );
}
