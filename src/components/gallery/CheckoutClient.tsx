"use client";

import * as React from "react";
import Link from "next/link";
import { Button, Divider, Input } from "@/components/ui";
import type { RecalculatedCart } from "@/services/cart.service";
import { archivalShippingProvider } from "@/services/shipping/shipping.provider";
import { submitCheckoutAction } from "@/actions/commerce.actions";
import { formatPriceBRLFromCents } from "@/lib/formatters";

export interface CheckoutClientProps {
  cart: RecalculatedCart;
  paguezyConfigured: boolean;
  supabaseConfigured: boolean;
}

export function CheckoutClient({
  cart,
  paguezyConfigured,
  supabaseConfigured,
}: CheckoutClientProps) {
  const [customerName, setCustomerName] = React.useState("");
  const [customerEmail, setCustomerEmail] = React.useState("");
  const [customerPhone, setCustomerPhone] = React.useState("");
  const [shippingService, setShippingService] = React.useState<
    "archival_standard" | "studio_pickup"
  >("archival_standard");
  const [postalCode, setPostalCode] = React.useState("");
  const [street, setStreet] = React.useState("");
  const [number, setNumber] = React.useState("");
  const [complement, setComplement] = React.useState("");
  const [neighborhood, setNeighborhood] = React.useState("");
  const [city, setCity] = React.useState("");
  const [stateUf, setStateUf] = React.useState("");
  const [notes, setNotes] = React.useState("");

  const [submitting, setSubmitting] = React.useState(false);
  const [resultMessage, setResultMessage] = React.useState<string | null>(null);

  const quote = archivalShippingProvider.calculateQuote({
    postalCode: postalCode || "01310-100",
    service: shippingService,
    itemCount: cart.totalItems,
  });

  const estimatedTotalCents = cart.subtotalCents + quote.priceCents;

  if (cart.items.length === 0) {
    return (
      <div className="border border-stone bg-surface-elevated p-10 text-center space-y-4">
        <p className="font-serif text-3xl text-charcoal">
          Nenhum item na sacola para finalizar.
        </p>
        <Link
          href="/galeria"
          className="inline-flex border border-charcoal bg-charcoal px-5 py-2.5 font-tech text-[11px] font-medium tracking-[0.15em] text-paper uppercase"
        >
          Voltar à galeria
        </Link>
      </div>
    );
  }

  const handleSubmit = async (event: React.FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setSubmitting(true);
    setResultMessage(null);

    try {
      const res = await submitCheckoutAction({
        customer_name: customerName,
        customer_email: customerEmail,
        customer_phone: customerPhone,
        shipping_service: shippingService,
        shipping_address: {
          recipient_name: customerName,
          postal_code: postalCode,
          street,
          number,
          complement,
          neighborhood,
          city,
          state: stateUf.toUpperCase(),
        },
        notes,
      });

      if (res.ok && res.checkoutUrl) {
        window.location.href = res.checkoutUrl;
        return;
      }

      setResultMessage(res.message);
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <div className="grid gap-12 lg:grid-cols-12 lg:items-start">
      <form onSubmit={handleSubmit} className="space-y-8 lg:col-span-7">
        {!supabaseConfigured || !paguezyConfigured ? (
          <div
            role="status"
            className="border-l-[3px] border-oxide bg-surface p-5 text-sm leading-relaxed text-charcoal space-y-1.5"
          >
            <p className="font-tech text-[11px] font-medium tracking-[0.14em] text-oxide uppercase">
              Ambiente Sandbox Paguezy / Supabase pendente
            </p>
            <p>
              O fluxo completo de validação server-side, reserva atômica de
              estoque e integração com o gateway <strong>Paguezy</strong> está
              implementado, mas as credenciais de ambiente (<code>.env.local</code>)
              ainda não estão configuradas. Nenhum pagamento é simulado.
            </p>
          </div>
        ) : null}

        <section className="space-y-4">
          <Divider label="01 · Seus dados (sem necessidade de conta)" />
          <Input
            label="Nome completo"
            value={customerName}
            onChange={(e) => setCustomerName(e.target.value)}
            required
          />
          <div className="grid gap-4 sm:grid-cols-2">
            <Input
              label="E-mail"
              type="email"
              value={customerEmail}
              onChange={(e) => setCustomerEmail(e.target.value)}
              required
            />
            <Input
              label="Telefone / WhatsApp com DDD"
              value={customerPhone}
              onChange={(e) => setCustomerPhone(e.target.value)}
              placeholder="(11) 99999-9999"
              required
            />
          </div>
        </section>

        <section className="space-y-4">
          <Divider label="02 · Envio e endereço" />

          <div className="grid gap-3 sm:grid-cols-2">
            <button
              type="button"
              aria-pressed={shippingService === "archival_standard"}
              onClick={() => setShippingService("archival_standard")}
              className={`border p-4 text-left cursor-pointer ${
                shippingService === "archival_standard"
                  ? "border-charcoal bg-surface"
                  : "border-stone bg-paper"
              }`}
            >
              <p className="font-tech text-[11px] font-medium tracking-[0.14em] uppercase">
                Cilindro arquivístico
              </p>
              <p className="mt-1 font-sans text-xs text-muted-foreground">
                Envio rígido protegido com papel glassine pH neutro.
              </p>
            </button>

            <button
              type="button"
              aria-pressed={shippingService === "studio_pickup"}
              onClick={() => setShippingService("studio_pickup")}
              className={`border p-4 text-left cursor-pointer ${
                shippingService === "studio_pickup"
                  ? "border-charcoal bg-surface"
                  : "border-stone bg-paper"
              }`}
            >
              <p className="font-tech text-[11px] font-medium tracking-[0.14em] uppercase">
                Retirada no ateliê (SP)
              </p>
              <p className="mt-1 font-sans text-xs text-muted-foreground">
                Sem custo de frete, mediante agendamento prévio.
              </p>
            </button>
          </div>

          <div className="grid gap-4 sm:grid-cols-3">
            <Input
              label="CEP"
              value={postalCode}
              onChange={(e) => setPostalCode(e.target.value)}
              placeholder="01310-100"
              required
            />
            <div className="sm:col-span-2">
              <Input
                label="Logradouro"
                value={street}
                onChange={(e) => setStreet(e.target.value)}
                required
              />
            </div>
          </div>

          <div className="grid gap-4 sm:grid-cols-3">
            <Input
              label="Número"
              value={number}
              onChange={(e) => setNumber(e.target.value)}
              required
            />
            <Input
              label="Complemento"
              value={complement}
              onChange={(e) => setComplement(e.target.value)}
            />
            <Input
              label="Bairro"
              value={neighborhood}
              onChange={(e) => setNeighborhood(e.target.value)}
              required
            />
          </div>

          <div className="grid gap-4 sm:grid-cols-3">
            <div className="sm:col-span-2">
              <Input
                label="Cidade"
                value={city}
                onChange={(e) => setCity(e.target.value)}
                required
              />
            </div>
            <Input
              label="UF"
              maxLength={2}
              placeholder="SP"
              value={stateUf}
              onChange={(e) => setStateUf(e.target.value.toUpperCase())}
              required
            />
          </div>

          <Input
            label="Observações de entrega (opcional)"
            value={notes}
            onChange={(e) => setNotes(e.target.value)}
          />
        </section>

        {resultMessage ? (
          <p
            role="alert"
            className="border border-oxide bg-oxide/10 p-4 font-sans text-sm text-oxide"
          >
            {resultMessage}
          </p>
        ) : null}

        <Button
          type="submit"
          variant="primary"
          size="lg"
          className="w-full"
          disabled={submitting}
        >
          {submitting
            ? "Validando estoque e iniciando Paguezy..."
            : `Prosseguir para pagamento Paguezy · ${formatPriceBRLFromCents(
                estimatedTotalCents
              )}`}
        </Button>
      </form>

      {/* Resumo imutável do pedido */}
      <aside className="border border-charcoal bg-surface-elevated p-6 space-y-5 lg:col-span-5">
        <h2 className="font-serif text-3xl text-charcoal">Resumo do pedido</h2>

        <ul className="divide-y divide-stone/70 text-sm">
          {cart.items.map((item) => (
            <li key={item.variantId} className="flex justify-between gap-4 py-3">
              <div>
                <p className="font-serif text-lg text-charcoal">
                  {item.artworkTitle}
                </p>
                <p className="font-tech text-[10px] tracking-[0.12em] text-muted-foreground uppercase">
                  {item.variantLabel} × {item.quantity}
                </p>
              </div>
              <span className="font-tech tabular-nums text-charcoal">
                {formatPriceBRLFromCents(item.lineTotalCents)}
              </span>
            </li>
          ))}
        </ul>

        <Divider />

        <div className="space-y-2 text-sm">
          <div className="flex justify-between">
            <span className="text-muted-foreground">Subtotal</span>
            <span className="font-tech tabular-nums">
              {formatPriceBRLFromCents(cart.subtotalCents)}
            </span>
          </div>
          <div className="flex justify-between">
            <span className="text-muted-foreground">{quote.serviceLabel}</span>
            <span className="font-tech tabular-nums">
              {quote.priceCents === 0
                ? "Grátis"
                : formatPriceBRLFromCents(quote.priceCents)}
            </span>
          </div>
        </div>

        <Divider />

        <div className="flex items-baseline justify-between">
          <span className="font-tech text-xs tracking-[0.14em] uppercase">
            Total estimado
          </span>
          <span className="font-serif text-3xl text-charcoal tabular-nums">
            {formatPriceBRLFromCents(estimatedTotalCents)}
          </span>
        </div>

        <p className="font-sans text-xs leading-relaxed text-muted-foreground">
          Nenhum dado de cartão é armazenado pela ISKRA. Todos os valores são
          recalculados no servidor e processados pelo gateway oficial Paguezy.
        </p>
      </aside>
    </div>
  );
}
