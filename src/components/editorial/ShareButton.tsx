"use client";

import * as React from "react";
import { Check, Share2 } from "lucide-react";

export interface ShareButtonProps {
  title: string;
}

export function ShareButton({ title }: ShareButtonProps) {
  const [copied, setCopied] = React.useState(false);

  const handleShare = async () => {
    const url = typeof window !== "undefined" ? window.location.href : "";
    if (!url) return;

    if (typeof navigator !== "undefined" && typeof navigator.share === "function") {
      try {
        await navigator.share({ title, url });
        return;
      } catch {
        // Fallback silencioso para cópia de link caso o usuário cancele o share nativo
      }
    }

    if (typeof navigator !== "undefined" && navigator.clipboard) {
      await navigator.clipboard.writeText(url);
      setCopied(true);
      setTimeout(() => setCopied(false), 2400);
    }
  };

  return (
    <button
      type="button"
      onClick={handleShare}
      className="inline-flex items-center gap-2 border border-stone/70 px-3.5 py-2 font-tech text-[11px] font-medium tracking-[0.14em] text-charcoal uppercase transition-colors hover:border-charcoal hover:bg-surface/65 cursor-pointer"
    >
      {copied ? (
        <>
          <Check className="size-3.5 text-oxide" aria-hidden="true" />
          <span>Link copiado</span>
        </>
      ) : (
        <>
          <Share2 className="size-3.5" aria-hidden="true" />
          <span>Compartilhar</span>
        </>
      )}
    </button>
  );
}
