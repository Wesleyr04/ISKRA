"use client";

import * as React from "react";
import Link from "next/link";
import Image from "next/image";
import { Minus, Plus, Trash2 } from "lucide-react";
import { Button, Divider } from "@/components/ui";
import type { RecalculatedCart } from "@/services/cart.service";
import { updateCartItemQuantityAction } from "@/actions/commerce.actions";
import { formatPriceBRLFromCents } from "@/lib/formatters";

export interface CartPageClientProps {
  initialCart: RecalculatedCart;
}

export function CartPageClient({ initialCart }: CartPageClientProps) {
  const [cart, setCart] = React.useState<RecalculatedCart>(initialCart);
  const [busyVariantId, setBusyVariantId] = React.useState<string | null>(null);

  const handleQuantityChange = async (variantId: string, nextQty: number) => {
    setBusyVariantId(variantId);
    try {
      const res = await updateCartItemQuantityAction({
        variantId,
        quantity: Math.max(0, nextQty),
      });
      if (res.ok && res.cart) {
        setCart(res.cart);
      }
    } finally {
      setBusyVariantId(null);
    }
  };

  if (cart.items.length === 0) {
    return (
      <div className="border border-stone bg-surface-elevated p-10 text-center space-y-4">
        <p className="font-serif text-3xl text-charcoal">
          Sua sacola está vazia.
        </p>
        <p className="mx-auto max-w-md font-sans text-sm text-muted-foreground">
          Explore a galeria de prints autorais da ISKRA para conhecer cada obra,
          seu contexto artístico e edições disponíveis.
        </p>
        <div className="pt-2">
          <Link
            href="/galeria"
            className="inline-flex border border-charcoal bg-charcoal px-5 py-2.5 font-tech text-[11px] font-medium tracking-[0.15em] text-paper uppercase hover:bg-oxide hover:border-oxide"
          >
            Explorar galeria
          </Link>
        </div>
      </div>
    );
  }

  return (
    <div className="grid gap-12 lg:grid-cols-12 lg:items-start">
      <div className="divide-y divide-stone border-y border-stone lg:col-span-8">
        {cart.items.map((item) => {
          const busy = busyVariantId === item.variantId;
          return (
            <article
              key={item.variantId}
              className="grid gap-5 py-6 sm:grid-cols-12 sm:items-center"
            >
              <div className="sm:col-span-3">
                <Link
                  href={`/galeria/${item.artworkSlug}`}
                  className="relative block aspect-[4/5] w-full overflow-hidden bg-surface"
                >
                  <Image
                    src={item.imageSrc}
                    alt={item.imageAlt}
                    fill
                    sizes="160px"
                    className="artwork-surface object-contain p-2"
                  />
                </Link>
              </div>

              <div className="space-y-2 sm:col-span-6">
                <p className="type-meta text-muted-foreground">
                  {item.dimensionsCm} · SKU {item.variantSku}
                </p>
                <h2 className="font-serif text-2xl text-charcoal">
                  <Link
                    href={`/galeria/${item.artworkSlug}`}
                    className="hover:underline underline-offset-4"
                  >
                    {item.artworkTitle}
                  </Link>
                </h2>
                <p className="font-sans text-xs text-muted-foreground">
                  {item.paperMaterial}
                </p>
                <p className="font-tech text-xs text-charcoal tabular-nums">
                  {formatPriceBRLFromCents(item.unitPriceCents)} / unidade
                </p>
              </div>

              <div className="flex flex-col items-start gap-3 sm:col-span-3 sm:items-end">
                <div className="inline-flex items-center border border-stone bg-paper">
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() =>
                      handleQuantityChange(item.variantId, item.quantity - 1)
                    }
                    aria-label={`Diminuir quantidade de ${item.artworkTitle}`}
                    className="p-2 text-charcoal hover:bg-surface cursor-pointer disabled:opacity-40"
                  >
                    <Minus className="size-3.5" aria-hidden="true" />
                  </button>
                  <span className="px-3 font-tech text-xs tabular-nums">
                    {item.quantity}
                  </span>
                  <button
                    type="button"
                    disabled={busy || item.quantity >= item.maxStock}
                    onClick={() =>
                      handleQuantityChange(item.variantId, item.quantity + 1)
                    }
                    aria-label={`Aumentar quantidade de ${item.artworkTitle}`}
                    className="p-2 text-charcoal hover:bg-surface cursor-pointer disabled:opacity-40"
                  >
                    <Plus className="size-3.5" aria-hidden="true" />
                  </button>
                </div>

                <p className="font-tech text-sm font-medium text-charcoal tabular-nums">
                  {formatPriceBRLFromCents(item.lineTotalCents)}
                </p>

                <button
                  type="button"
                  disabled={busy}
                  onClick={() => handleQuantityChange(item.variantId, 0)}
                  className="inline-flex items-center gap-1 font-tech text-[10px] tracking-[0.14em] text-oxide uppercase hover:underline cursor-pointer"
                >
                  <Trash2 className="size-3" aria-hidden="true" />
                  <span>Remover</span>
                </button>
              </div>
            </article>
          );
        })}
      </div>

      {/* Resumo calculado no servidor */}
      <aside className="border border-charcoal bg-surface-elevated p-6 space-y-5 lg:col-span-4">
        <h2 className="font-serif text-3xl text-charcoal">Resumo</h2>

        <div className="space-y-2.5 text-sm">
          <div className="flex justify-between">
            <span className="text-muted-foreground">
              Itens ({cart.totalItems})
            </span>
            <span className="font-tech tabular-nums text-charcoal">
              {formatPriceBRLFromCents(cart.subtotalCents)}
            </span>
          </div>
          <div className="flex justify-between">
            <span className="text-muted-foreground">Envio arquivístico</span>
            <span className="font-tech text-xs text-muted-foreground uppercase">
              Calculado no checkout
            </span>
          </div>
        </div>

        <Divider />

        <div className="flex items-baseline justify-between">
          <span className="font-tech text-xs tracking-[0.14em] uppercase">
            Subtotal
          </span>
          <span className="font-serif text-3xl text-charcoal tabular-nums">
            {formatPriceBRLFromCents(cart.subtotalCents)}
          </span>
        </div>

        <Link href="/checkout" className="block">
          <Button variant="primary" size="lg" className="w-full">
            Seguir para o checkout
          </Button>
        </Link>

        <p className="font-sans text-xs leading-relaxed text-muted-foreground">
          Não é necessário criar conta. Preços e disponibilidade são validados
          no servidor antes do pagamento via Paguezy.
        </p>
      </aside>
    </div>
  );
}
