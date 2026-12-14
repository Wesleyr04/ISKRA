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
      {/* Backdrop discreto */}
      <div
        aria-hidden="true"
        onClick={onClose}
        className="fixed inset-0 bg-foreground/25 transition-opacity"
      />

      {/* Painel lateral reto com linhas de 1px */}
      <div className="relative z-10 flex h-full w-full max-w-md flex-col justify-between border-l border-border bg-background text-foreground">
        {/* Cabeçalho do Drawer */}
        <div className="flex h-12 shrink-0 items-center justify-between border-b border-border px-6">
          <span className="font-mono text-[11px] font-medium tracking-[0.22em] text-foreground uppercase">
            AQUISIÇÃO DIRETA · ZERO CADASTRO
          </span>

          <button
            ref={closeButtonRef}
            type="button"
            onClick={onClose}
            aria-label="Fechar gaveta de compra"
            className="inline-flex size-8 items-center justify-center border border-transparent text-foreground transition-colors hover:border-border hover:bg-surface cursor-pointer focus-visible:outline-none focus-visible:border-foreground"
          >
            <X className="size-4" aria-hidden="true" />
          </button>
        </div>

        {/* Corpo do Drawer */}
        <div className="flex-1 overflow-y-auto px-6 py-6">
          {/* Resumo da Obra */}
          <div className="flex gap-4 border-b border-border pb-6">
            <div className="relative h-28 w-20 shrink-0 overflow-hidden border border-border bg-surface">
              <Image
                src={artwork.imageSrc}
                alt={artwork.imageAlt}
                fill
                sizes="80px"
                className="object-cover"
              />
            </div>

            <div className="min-w-0 flex-1">
              <span className="font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase">
                {artwork.year} · {artwork.edition}
              </span>
              <h2
                id="purchase-drawer-title"
                className="mt-1 font-serif text-xl leading-snug font-normal text-foreground"
              >
                {artwork.title}
              </h2>
              <p className="mt-1 font-mono text-xs text-muted-foreground">
                {artwork.dimensions} · Sem moldura
              </p>
              {artwork.price !== undefined ? (
                <p className="mt-2 font-mono text-base font-medium text-foreground tabular-nums">
                  {formatCurrencyBRL(artwork.price)}
                </p>
              ) : null}
            </div>
          </div>

          {/* Escolha de Envio ou Retirada */}
          <div className="mt-6">
            <span className="block font-mono text-[10px] tracking-[0.2em] text-muted-foreground uppercase">
              MODALIDADE DE ENTREGA
            </span>

            <div className="mt-2.5 grid grid-cols-1 gap-2">
              <button
                type="button"
                aria-pressed={fulfillment === "shipping"}
                onClick={() => setFulfillment("shipping")}
                className={cn(
                  "flex flex-col border p-3.5 text-left transition-colors cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-foreground",
                  fulfillment === "shipping"
                    ? "border-foreground bg-surface/80"
                    : "border-border bg-background hover:bg-surface/40"
                )}
              >
                <span className="font-mono text-[11px] font-medium tracking-[0.16em] text-foreground uppercase">
                  ENVIO NACIONAL · TUBO ARQUIVÍSTICO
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
                  "flex flex-col border p-3.5 text-left transition-colors cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-foreground",
                  fulfillment === "pickup"
                    ? "border-foreground bg-surface/80"
                    : "border-border bg-background hover:bg-surface/40"
                )}
              >
                <span className="font-mono text-[11px] font-medium tracking-[0.16em] text-foreground uppercase">
                  RETIRADA NO ATELIÊ · SÃO PAULO
                </span>
                <span className="mt-1 font-serif text-sm leading-relaxed text-muted-foreground">
                  {STUDIO_META.pickupDetails}
                </span>
              </button>
            </div>
          </div>

          {/* Campo opcional para CEP/cidade ou dedicatória (sem exigir conta) */}
          <div className="mt-6">
            <label
              htmlFor="purchase-note"
              className="block font-mono text-[10px] tracking-[0.2em] text-muted-foreground uppercase"
            >
              CIDADE / CEP PARA FRETE OU OBSERVAÇÃO (OPCIONAL)
            </label>
            <input
              id="purchase-note"
              type="text"
              maxLength={140}
              value={buyerNote}
              onChange={(event) => setBuyerNote(event.target.value)}
              placeholder="Ex.: São Paulo, CEP 01220-000"
              className="mt-2 h-10 w-full rounded-none border border-border bg-background px-3 font-mono text-xs text-foreground placeholder:text-muted-foreground/60 focus:border-foreground focus:outline-none"
            />
          </div>

          {/* Nota editorial sobre o fechamento direto */}
          <div className="mt-6 border-t border-border pt-5 font-serif text-sm leading-relaxed text-muted-foreground">
            <p>
              Nenhuma conta ou cadastro é solicitado. Ao avançar, você fala
              diretamente com o ateliê com os dados desta prancha já
              preenchidos para confirmar o frete e concluir via PIX ou cartão.
            </p>
          </div>
        </div>

        {/* Rodapé de ação direta */}
        <div className="shrink-0 border-t border-border bg-background px-6 py-5 space-y-2.5">
          <a
            href={whatsAppUrl}
            target="_blank"
            rel="noopener noreferrer"
            className="flex h-11 w-full items-center justify-center gap-2 border border-foreground bg-foreground px-5 font-mono text-xs tracking-[0.18em] text-background uppercase transition-colors hover:bg-transparent hover:text-foreground focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-foreground"
          >
            <span>Concluir pelo WhatsApp</span>
            <ArrowUpRight className="size-3.5" aria-hidden="true" />
          </a>

          <a
            href={mailtoUrl}
            className="flex h-10 w-full items-center justify-center gap-2 border border-border bg-transparent px-5 font-mono text-[11px] tracking-[0.16em] text-foreground uppercase transition-colors hover:border-foreground hover:bg-surface focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-foreground"
          >
            <span>Reservar por e-mail ({STUDIO_META.email})</span>
          </a>
        </div>
      </div>
    </div>
  );
}
