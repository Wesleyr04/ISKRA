import { z } from "zod";
import {
  isProductionRuntime,
  tryResolvePublicSiteUrl,
} from "@/lib/site-url";

const publicEnvSchema = z.object({
  NEXT_PUBLIC_SITE_URL: z.string().url().optional(),
  NEXT_PUBLIC_SUPABASE_URL: z.string().url().optional(),
  NEXT_PUBLIC_SUPABASE_ANON_KEY: z.string().min(20).optional(),
});

const serverEnvSchema = publicEnvSchema.extend({
  SUPABASE_SERVICE_ROLE_KEY: z.string().min(20).optional(),
  ARTWORK_AUTO_PUBLISH: z
    .enum(["true", "false"])
    .default("true")
    .transform((v) => v === "true"),
  MAX_FORCE_PER_ARTWORK_PER_MONTH: z.coerce
    .number()
    .int()
    .min(1)
    .max(500)
    .default(50),
  MAX_ARTWORKS_PER_PARTICIPANT_PER_DAY: z.coerce
    .number()
    .int()
    .min(1)
    .max(100)
    .default(5),
  MAX_NEW_PINS_PER_PARTICIPANT_PER_DAY: z.coerce
    .number()
    .int()
    .min(1)
    .max(500)
    .default(30),
  MAX_AUDIO_FILE_SIZE_MB: z.coerce
    .number()
    .int()
    .min(1)
    .max(100)
    .default(50),
  ISKRA_SESSION_HMAC_SECRET: z.string().min(16).optional(),
  ISKRA_NETWORK_SALT_SECRET: z.string().min(16).optional(),
  ISKRA_ADMIN_SETUP_SECRET: z.string().min(16).optional(),
  ISKRA_GEOLOCATION_MAX_ACCURACY_METERS: z.coerce
    .number()
    .int()
    .min(25)
    .max(5000)
    .default(500),
  ISKRA_GEOLOCATION_TIMEOUT_MS: z.coerce
    .number()
    .int()
    .min(1000)
    .max(30000)
    .default(10000),
  ISKRA_GEOLOCATION_BOUNDARY_TOLERANCE_METERS: z.coerce
    .number()
    .int()
    .min(0)
    .max(150)
    .default(75),
});

function nonEmpty(value: string | undefined): string | undefined {
  const trimmed = value?.trim();
  return trimmed && trimmed.length > 0 ? trimmed : undefined;
}

function normalizeSupabaseOrigin(value: string | undefined): string | undefined {
  const cleaned = nonEmpty(value);
  if (!cleaned) return undefined;
  try {
    return new URL(cleaned).origin;
  } catch {
    return cleaned;
  }
}

export function getPublicSupabaseEnv() {
  const parsed = publicEnvSchema.safeParse({
    NEXT_PUBLIC_SITE_URL: nonEmpty(process.env.NEXT_PUBLIC_SITE_URL),
    NEXT_PUBLIC_SUPABASE_URL: normalizeSupabaseOrigin(
      process.env.NEXT_PUBLIC_SUPABASE_URL
    ),
    NEXT_PUBLIC_SUPABASE_ANON_KEY: nonEmpty(
      process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY
    ),
  });

  const resolvedSiteUrl =
    tryResolvePublicSiteUrl() ??
    (isProductionRuntime() ? "" : "http://localhost:3000");

  if (!parsed.success) {
    return {
      siteUrl: resolvedSiteUrl,
      supabaseUrl: undefined,
      supabaseAnonKey: undefined,
    };
  }

  return {
    siteUrl: resolvedSiteUrl,
    supabaseUrl: parsed.data.NEXT_PUBLIC_SUPABASE_URL,
    supabaseAnonKey: parsed.data.NEXT_PUBLIC_SUPABASE_ANON_KEY,
  };
}

export function getServerSupabaseEnv() {
  const parsed = serverEnvSchema.safeParse({
    NEXT_PUBLIC_SITE_URL: nonEmpty(process.env.NEXT_PUBLIC_SITE_URL),
    NEXT_PUBLIC_SUPABASE_URL: normalizeSupabaseOrigin(
      process.env.NEXT_PUBLIC_SUPABASE_URL
    ),
    NEXT_PUBLIC_SUPABASE_ANON_KEY: nonEmpty(
      process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY
    ),
    SUPABASE_SERVICE_ROLE_KEY: nonEmpty(process.env.SUPABASE_SERVICE_ROLE_KEY),
    ARTWORK_AUTO_PUBLISH: nonEmpty(process.env.ARTWORK_AUTO_PUBLISH) ?? "true",
    MAX_FORCE_PER_ARTWORK_PER_MONTH:
      nonEmpty(process.env.MAX_FORCE_PER_ARTWORK_PER_MONTH) ?? "50",
    MAX_ARTWORKS_PER_PARTICIPANT_PER_DAY:
      nonEmpty(process.env.MAX_ARTWORKS_PER_PARTICIPANT_PER_DAY) ?? "5",
    MAX_NEW_PINS_PER_PARTICIPANT_PER_DAY:
      nonEmpty(process.env.MAX_NEW_PINS_PER_PARTICIPANT_PER_DAY) ?? "30",
    MAX_AUDIO_FILE_SIZE_MB:
      nonEmpty(process.env.MAX_AUDIO_FILE_SIZE_MB) ?? "50",
    ISKRA_SESSION_HMAC_SECRET: nonEmpty(process.env.ISKRA_SESSION_HMAC_SECRET),
    ISKRA_NETWORK_SALT_SECRET: nonEmpty(process.env.ISKRA_NETWORK_SALT_SECRET),
    ISKRA_ADMIN_SETUP_SECRET: nonEmpty(process.env.ISKRA_ADMIN_SETUP_SECRET),
    ISKRA_GEOLOCATION_MAX_ACCURACY_METERS:
      nonEmpty(process.env.ISKRA_GEOLOCATION_MAX_ACCURACY_METERS) ?? "500",
    ISKRA_GEOLOCATION_TIMEOUT_MS:
      nonEmpty(process.env.ISKRA_GEOLOCATION_TIMEOUT_MS) ?? "10000",
    ISKRA_GEOLOCATION_BOUNDARY_TOLERANCE_METERS:
      nonEmpty(process.env.ISKRA_GEOLOCATION_BOUNDARY_TOLERANCE_METERS) ?? "75",
  });

  const resolvedSiteUrl =
    tryResolvePublicSiteUrl() ??
    (isProductionRuntime() ? "" : "http://localhost:3000");

  if (!parsed.success) {
    return {
      siteUrl: resolvedSiteUrl,
      supabaseUrl: undefined,
      supabaseAnonKey: undefined,
      serviceRoleKey: undefined,
      artworkAutoPublish: true,
      maxForcePerArtworkPerMonth: 50,
      maxArtworksPerParticipantPerDay: 5,
      maxNewPinsPerParticipantPerDay: 30,
      maxAudioFileSizeMb: 50,
      maxAudioFileSizeBytes: 50 * 1024 * 1024,
      sessionHmacSecret: undefined,
      networkSaltSecret: undefined,
      adminSetupSecret: undefined,
      geolocationMaxAccuracyMeters: 500,
      geolocationTimeoutMs: 10000,
      geolocationBoundaryToleranceMeters: 75,
    };
  }

  return {
    siteUrl: resolvedSiteUrl,
    supabaseUrl: parsed.data.NEXT_PUBLIC_SUPABASE_URL,
    supabaseAnonKey: parsed.data.NEXT_PUBLIC_SUPABASE_ANON_KEY,
    serviceRoleKey: parsed.data.SUPABASE_SERVICE_ROLE_KEY,
    artworkAutoPublish: parsed.data.ARTWORK_AUTO_PUBLISH,
    maxForcePerArtworkPerMonth: parsed.data.MAX_FORCE_PER_ARTWORK_PER_MONTH,
    maxArtworksPerParticipantPerDay:
      parsed.data.MAX_ARTWORKS_PER_PARTICIPANT_PER_DAY,
    maxNewPinsPerParticipantPerDay:
      parsed.data.MAX_NEW_PINS_PER_PARTICIPANT_PER_DAY,
    maxAudioFileSizeMb: parsed.data.MAX_AUDIO_FILE_SIZE_MB,
    maxAudioFileSizeBytes: parsed.data.MAX_AUDIO_FILE_SIZE_MB * 1024 * 1024,
    sessionHmacSecret: parsed.data.ISKRA_SESSION_HMAC_SECRET,
    networkSaltSecret: parsed.data.ISKRA_NETWORK_SALT_SECRET,
    adminSetupSecret: parsed.data.ISKRA_ADMIN_SETUP_SECRET,
    geolocationMaxAccuracyMeters:
      parsed.data.ISKRA_GEOLOCATION_MAX_ACCURACY_METERS,
    geolocationTimeoutMs: parsed.data.ISKRA_GEOLOCATION_TIMEOUT_MS,
    geolocationBoundaryToleranceMeters:
      parsed.data.ISKRA_GEOLOCATION_BOUNDARY_TOLERANCE_METERS,
  };
}

export function isSupabaseConfigured(): boolean {
  const { supabaseUrl, supabaseAnonKey } = getPublicSupabaseEnv();
  return Boolean(supabaseUrl && supabaseAnonKey);
}

export function isSupabaseAdminConfigured(): boolean {
  const { supabaseUrl, serviceRoleKey } = getServerSupabaseEnv();
  return Boolean(supabaseUrl && serviceRoleKey);
}
