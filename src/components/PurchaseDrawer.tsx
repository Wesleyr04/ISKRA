"use client";

import * as React from "react";
import Image from "next/image";
import { ArrowUpRight, X } from "lucide-react";
import {
  type Artwork,
  STUDIO_META,
  buildDirectMailtoUrl,
  buildDirectWhatsAppUrl,
  formatCurrencyBRL,
} from "@/data/iskra";
import { cn } from "@/lib/utils";

export interface PurchaseDrawerProps {
  artwork: Artwork | null;
  isOpen: boolean;
  onClose: () => void;
}

export function PurchaseDrawer({
  artwork,
  isOpen,
  onClose,
}: PurchaseDrawerProps) {
  const [fulfillment, setFulfillment] = React.useState<"shipping" | "pickup">(
    "shipping"
  );
  const [buyerNote, setBuyerNote] = React.useState<string>("");
  const closeButtonRef = React.useRef<HTMLButtonElement | null>(null);

  React.useEffect(() => {
    if (!isOpen) return;

    const previousOverflow = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    closeButtonRef.current?.focus();

    return () => {
      document.body.style.overflow = previousOverflow;
    };
  }, [isOpen]);

  if (!isOpen || !artwork) {
    return null;
  }

  const whatsAppUrl = buildDirectWhatsAppUrl(artwork, fulfillment, buyerNote);
  const mailtoUrl = buildDirectMailtoUrl(artwork, fulfillment, buyerNote);

  return (
    <div
      role="dialog"
      aria-modal="true"
      aria-labelledby="purchase-drawer-title"
      className="fixed inset-0 z-50 flex justify-end"
    >
      <div
        aria-hidden="true"
        onClick={onClose}
        className="fixed inset-0 bg-foreground/20 transition-opacity"
      />

      <div className="relative z-10 flex h-full w-full max-w-md flex-col justify-between border-l border-border bg-background text-foreground">
        {/* Cabeçalho discreto */}
        <div className="flex h-12 shrink-0 items-center justify-between border-b border-border/80 px-6">
          <span className="font-mono text-[10px] tracking-[0.2em] text-muted-foreground uppercase">
            Consulta ao ateliê · Iskra
          </span>

          <button
            ref={closeButtonRef}
            type="button"
            onClick={onClose}
            aria-label="Fechar painel"
            className="inline-flex size-8 items-center justify-center text-muted-foreground transition-colors hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:text-foreground"
          >
            <X className="size-4 stroke-[1.5]" aria-hidden="true" />
          </button>
        </div>

        {/* Conteúdo */}
        <div className="flex-1 overflow-y-auto px-6 py-7">
          <div className="flex gap-4 border-b border-border/80 pb-6">
            <div className="relative h-28 w-20 shrink-0 overflow-hidden bg-surface">
              <Image
                src={artwork.imageSrc}
                alt={artwork.imageAlt}
                fill
                sizes="80px"
                className="object-cover"
              />
            </div>

            <div className="min-w-0 flex-1">
              <span className="font-mono text-[10px] tracking-[0.16em] text-muted-foreground uppercase">
                {artwork.year} · {artwork.edition}
              </span>
              <h2
                id="purchase-drawer-title"
                className="mt-1 font-serif text-xl leading-snug font-normal text-foreground"
              >
                {artwork.title}
              </h2>
              <p className="mt-1 font-mono text-[11px] text-muted-foreground">
                {artwork.dimensions} · {artwork.shippingSummary}
              </p>
              {artwork.price !== undefined ? (
                <p className="mt-2 font-mono text-xs text-foreground/85 tabular-nums">
                  Referência: {formatCurrencyBRL(artwork.price)}
                </p>
              ) : null}
            </div>
          </div>

          <p className="mt-6 font-serif text-[15px] leading-[1.7] text-muted-foreground">
            As obras disponíveis saem diretamente da mapoteca do ateliê, sem
            intermediação automatizada. Escolha abaixo como prefere receber ou
            ver o trabalho:
          </p>

          <div className="mt-5 space-y-2.5">
            <button
              type="button"
              aria-pressed={fulfillment === "shipping"}
              onClick={() => setFulfillment("shipping")}
              className={cn(
                "flex w-full flex-col border p-3.5 text-left transition-colors cursor-pointer focus-visible:outline-none",
                fulfillment === "shipping"
                  ? "border-foreground/60 bg-surface/65"
                  : "border-border/80 bg-background hover:bg-surface/35"
              )}
            >
              <span className="font-mono text-[10px] tracking-[0.18em] text-foreground uppercase">
                Envio em cilindro arquivístico
              </span>
              <span className="mt-1 font-serif text-sm leading-relaxed text-muted-foreground">
                {STUDIO_META.shippingDetails}
              </span>
            </button>

            <button
              type="button"
              aria-pressed={fulfillment === "pickup"}
              onClick={() => setFulfillment("pickup")}
              className={cn(
                "flex w-full flex-col border p-3.5 text-left transition-colors cursor-pointer focus-visible:outline-none",
                fulfillment === "pickup"
                  ? "border-foreground/60 bg-surface/65"
                  : "border-border/80 bg-background hover:bg-surface/35"
              )}
            >
              <span className="font-mono text-[10px] tracking-[0.18em] text-foreground uppercase">
                Visita &amp; retirada em São Paulo
              </span>
              <span className="mt-1 font-serif text-sm leading-relaxed text-muted-foreground">
                {STUDIO_META.pickupDetails}
              </span>
            </button>
          </div>

          <div className="mt-6">
            <label
              htmlFor="studio-inquiry-note"
              className="block font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase"
            >
              Cidade ou recado breve (opcional)
            </label>
            <input
              id="studio-inquiry-note"
              type="text"
              maxLength={140}
              value={buyerNote}
              onChange={(event) => setBuyerNote(event.target.value)}
              placeholder="Ex.: Belo Horizonte / dúvida sobre moldura"
              className="mt-2 h-10 w-full rounded-none border border-border bg-background px-3 font-serif text-sm text-foreground placeholder:text-muted-foreground/60 focus:border-foreground focus:outline-none"
            />
          </div>
        </div>

        {/* Contato direto */}
        <div className="shrink-0 border-t border-border/80 bg-background px-6 py-5 space-y-2.5">
          <a
            href={whatsAppUrl}
            target="_blank"
            rel="noopener noreferrer"
            className="flex h-10 w-full items-center justify-center gap-2 border border-foreground/80 bg-foreground px-5 font-mono text-[11px] tracking-[0.18em] text-background uppercase transition-colors hover:bg-transparent hover:text-foreground focus-visible:outline-none"
          >
            <span>Escrever por WhatsApp</span>
            <ArrowUpRight className="size-3.5" aria-hidden="true" />
          </a>

          <a
            href={mailtoUrl}
            className="flex h-10 w-full items-center justify-center border border-border bg-transparent px-5 font-mono text-[10px] tracking-[0.16em] text-muted-foreground uppercase transition-colors hover:border-foreground/50 hover:text-foreground focus-visible:outline-none"
          >
            <span>Ou enviar e-mail ({STUDIO_META.email})</span>
          </a>
        </div>
      </div>
    </div>
  );
}
