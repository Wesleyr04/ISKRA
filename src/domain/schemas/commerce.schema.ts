import { z } from "zod";

const cepRegex = /^\d{5}-?\d{3}$/;
const slugPattern = /^[a-z0-9]+(?:-[a-z0-9]+)*$/;

export const cartMutationSchema = z.object({
  artworkSlug: z.string().trim().min(2).max(120),
  variantId: z.string().trim().min(2).max(120),
  quantity: z.coerce.number().int().min(1).max(20),
});

export const cartQuantityUpdateSchema = z.object({
  variantId: z.string().trim().min(2).max(120),
  quantity: z.coerce.number().int().min(0).max(20),
});

export const shippingAddressSchema = z.object({
  recipient_name: z.string().trim().min(3, "Nome do destinatário obrigatório.").max(140),
  postal_code: z
    .string()
    .trim()
    .regex(cepRegex, "Informe um CEP brasileiro válido (ex.: 01310-100)."),
  street: z.string().trim().min(3, "Logradouro obrigatório.").max(180),
  number: z.string().trim().min(1, "Número obrigatório.").max(24),
  complement: z.string().trim().max(120).optional().or(z.literal("")),
  neighborhood: z.string().trim().min(2, "Bairro obrigatório.").max(120),
  city: z.string().trim().min(2, "Cidade obrigatória.").max(120),
  state: z
    .string()
    .trim()
    .length(2, "Informe a sigla UF com 2 letras (ex.: SP).")
    .transform((v) => v.toUpperCase()),
});

export const checkoutSubmitSchema = z.object({
  customer_name: z.string().trim().min(3, "Nome completo obrigatório.").max(140),
  customer_email: z.string().trim().email("Informe um e-mail válido.").max(180),
  customer_phone: z.string().trim().min(10, "Informe um telefone com DDD.").max(24),
  shipping_service: z.enum(["archival_standard", "studio_pickup"]).default("archival_standard"),
  shipping_address: shippingAddressSchema,
  notes: z.string().trim().max(400).optional().or(z.literal("")),
});

export type CheckoutSubmitInput = z.infer<typeof checkoutSubmitSchema>;

export const adminArtworkUpsertSchema = z.object({
  id: z.string().uuid().optional(),
  slug: z.string().trim().min(2).max(120).regex(slugPattern),
  collection_id: z.string().uuid().optional().or(z.literal("")),
  title: z.string().trim().min(2).max(180),
  subtitle: z.string().trim().max(260).optional().or(z.literal("")),
  year: z.string().trim().min(4).max(16),
  technique: z.string().trim().min(3).max(240),
  edition_type: z.enum(["open", "limited", "unique"]),
  edition_total: z.coerce.number().int().min(1).max(10000).optional(),
  is_available: z.boolean().default(true),
  is_published: z.boolean().default(false),
  story: z.string().trim().max(4000).optional().or(z.literal("")),
  inspiration: z.string().trim().max(2000).optional().or(z.literal("")),
  creative_process: z.string().trim().max(4000).optional().or(z.literal("")),
  artistic_intention: z.string().trim().max(2000).optional().or(z.literal("")),
});

export type AdminArtworkUpsertInput = z.infer<typeof adminArtworkUpsertSchema>;

export const adminVariantUpsertSchema = z.object({
  artwork_id: z.string().uuid(),
  sku: z.string().trim().min(3).max(60),
  label: z.string().trim().min(3).max(140),
  dimensions_cm: z.string().trim().min(3).max(60),
  paper_material: z.string().trim().min(3).max(160),
  finish: z.string().trim().max(180).optional().or(z.literal("")),
  price_cents: z.coerce.number().int().min(100, "Preço mínimo R$ 1,00."),
  stock_quantity: z.coerce.number().int().min(0).max(10000),
  edition_limit: z.coerce.number().int().min(1).max(10000).optional(),
});

export type AdminVariantUpsertInput = z.infer<typeof adminVariantUpsertSchema>;

export const adminFulfillmentUpdateSchema = z.object({
  orderId: z.string().uuid(),
  fulfillmentStatus: z.enum([
    "unfulfilled",
    "preparing",
    "shipped",
    "delivered",
    "cancelled",
  ]),
  trackingCode: z.string().trim().max(80).optional().or(z.literal("")),
});

export type AdminFulfillmentUpdateInput = z.infer<
  typeof adminFulfillmentUpdateSchema
>;

export const paguezyWebhookEventSchema = z.object({
  event_id: z.string().trim().min(3).max(160),
  event_type: z.string().trim().min(3).max(120),
  payment_id: z.string().trim().min(2).max(160),
  order_number: z.string().trim().min(3).max(80),
  status: z.enum([
    "pending",
    "authorized",
    "approved",
    "rejected",
    "cancelled",
    "refunded",
  ]),
  amount_cents: z.number().int().positive(),
  payment_method: z.string().trim().max(60).optional(),
});

export type PaguezyWebhookEvent = z.infer<typeof paguezyWebhookEventSchema>;
