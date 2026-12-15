export interface ShippingQuoteInput {
  readonly postalCode: string;
  readonly service: "archival_standard" | "studio_pickup";
  readonly itemCount: number;
}

export interface ShippingQuote {
  readonly provider: "iskra_archival_base" | "correios" | "melhor_envio";
  readonly serviceCode: "archival_standard" | "studio_pickup";
  readonly serviceLabel: string;
  readonly priceCents: number;
  readonly estimatedBusinessDays: number;
}

export interface ShippingProvider {
  calculateQuote(input: ShippingQuoteInput): ShippingQuote;
}

/**
 * Provedor base de envio em cilindro arquivístico (sem complexidade prematura).
 * A interface `ShippingProvider` deixa a arquitetura pronta para plugar
 * Correios ou Melhor Envio futuramente sem alterar checkout ou pedidos.
 */
export const archivalShippingProvider: ShippingProvider = {
  calculateQuote({ postalCode, service, itemCount }) {
    if (service === "studio_pickup") {
      return {
        provider: "iskra_archival_base",
        serviceCode: "studio_pickup",
        serviceLabel: "Retirada agendada no ateliê (São Paulo)",
        priceCents: 0,
        estimatedBusinessDays: 2,
      };
    }

    const digits = postalCode.replace(/\D/g, "");
    const firstDigit = digits[0] ?? "0";

    // Faixa base de envio em cilindro arquivístico rígido por macro-região de CEP
    const baseByRegion: Record<string, { cents: number; days: number }> = {
      "0": { cents: 3200, days: 4 }, // Grande SP
      "1": { cents: 3600, days: 5 }, // Interior SP
      "2": { cents: 4200, days: 6 }, // RJ / ES
      "3": { cents: 4200, days: 6 }, // MG
      "4": { cents: 5400, days: 9 }, // BA / SE
      "5": { cents: 5600, days: 10 }, // NE
      "6": { cents: 6200, days: 12 }, // Norte / NE
      "7": { cents: 4800, days: 8 }, // Centro-Oeste
      "8": { cents: 4400, days: 7 }, // Sul (PR / SC)
      "9": { cents: 4800, days: 8 }, // RS
    };

    const region = baseByRegion[firstDigit] ?? { cents: 4800, days: 8 };
    const extraTubeCents = Math.max(0, itemCount - 1) * 600;

    return {
      provider: "iskra_archival_base",
      serviceCode: "archival_standard",
      serviceLabel: "Envio em cilindro arquivístico rígido (base ISKRA)",
      priceCents: region.cents + extraTubeCents,
      estimatedBusinessDays: region.days,
    };
  },
};
