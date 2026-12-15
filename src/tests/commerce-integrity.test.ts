import { describe, expect, it } from "vitest";
import { recalculateCartServerSide } from "@/services/cart.service";
import { archivalShippingProvider } from "@/services/shipping/shipping.provider";
import {
  computeHmacSha256Hex,
  verifyHmacSha256Signature,
} from "@/lib/security/crypto";
import { checkoutSubmitSchema } from "@/domain/schemas/commerce.schema";

describe("E-commerce integrity, Paguezy HMAC and ShippingProvider", () => {
  it("recalculates totals strictly from server catalog and caps quantities to real stock", () => {
    const recalculated = recalculateCartServerSide([
      {
        artworkSlug: "vigilia-botanica-i",
        variantId: "var-vb1-a3",
        quantity: 99, // acima do estoque real (6)
      },
    ]);

    expect(recalculated.items).toHaveLength(1);
    expect(recalculated.items[0].quantity).toBe(6);
    expect(recalculated.items[0].unitPriceCents).toBe(68000);
    expect(recalculated.subtotalCents).toBe(68000 * 6);
    expect(recalculated.warnings.length).toBeGreaterThan(0);
  });

  it("verifies Paguezy webhook HMAC-SHA256 signatures in constant time", () => {
    const secret = "test_paguezy_secret_key_123456";
    const payload = JSON.stringify({
      event_id: "evt_001",
      order_number: "ISK-2026-ABC123",
      status: "approved",
    });

    const validSig = computeHmacSha256Hex(payload, secret);
    expect(verifyHmacSha256Signature(payload, validSig, secret)).toBe(true);
    expect(verifyHmacSha256Signature(payload, `sha256=${validSig}`, secret)).toBe(
      true
    );
    expect(verifyHmacSha256Signature(payload, "deadbeef", secret)).toBe(false);
    expect(verifyHmacSha256Signature(`${payload} `, validSig, secret)).toBe(false);
    expect(verifyHmacSha256Signature(payload, null, secret)).toBe(false);
  });

  it("calculates archival shipping quote and validates Brazilian CEP on checkout", () => {
    const pickup = archivalShippingProvider.calculateQuote({
      postalCode: "01310-100",
      service: "studio_pickup",
      itemCount: 2,
    });
    expect(pickup.priceCents).toBe(0);

    const standard = archivalShippingProvider.calculateQuote({
      postalCode: "01310-100",
      service: "archival_standard",
      itemCount: 2,
    });
    expect(standard.priceCents).toBeGreaterThan(0);

    const invalidCep = checkoutSubmitSchema.safeParse({
      customer_name: "Visitante Teste",
      customer_email: "visitante@exemplo.com",
      customer_phone: "11999999999",
      shipping_service: "archival_standard",
      shipping_address: {
        recipient_name: "Visitante Teste",
        postal_code: "123",
        street: "Av Paulista",
        number: "1000",
        neighborhood: "Bela Vista",
        city: "São Paulo",
        state: "SP",
      },
    });
    expect(invalidCep.success).toBe(false);
  });
});
