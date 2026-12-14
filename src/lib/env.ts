import { z } from "zod";

const publicEnvSchema = z.object({
  NEXT_PUBLIC_SITE_URL: z.string().url().optional(),
  NEXT_PUBLIC_SUPABASE_URL: z.string().url().optional(),
  NEXT_PUBLIC_SUPABASE_ANON_KEY: z.string().min(20).optional(),
});

const serverEnvSchema = publicEnvSchema.extend({
  SUPABASE_SERVICE_ROLE_KEY: z.string().min(20).optional(),
});

function nonEmpty(value: string | undefined): string | undefined {
  const trimmed = value?.trim();
  return trimmed && trimmed.length > 0 ? trimmed : undefined;
}

export function getPublicSupabaseEnv() {
  const parsed = publicEnvSchema.safeParse({
    NEXT_PUBLIC_SITE_URL: nonEmpty(process.env.NEXT_PUBLIC_SITE_URL),
    NEXT_PUBLIC_SUPABASE_URL: nonEmpty(process.env.NEXT_PUBLIC_SUPABASE_URL),
    NEXT_PUBLIC_SUPABASE_ANON_KEY: nonEmpty(
      process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY
    ),
  });

  if (!parsed.success) {
    return {
      siteUrl: "http://localhost:3000",
      supabaseUrl: undefined,
      supabaseAnonKey: undefined,
    };
  }

  return {
    siteUrl: parsed.data.NEXT_PUBLIC_SITE_URL ?? "http://localhost:3000",
    supabaseUrl: parsed.data.NEXT_PUBLIC_SUPABASE_URL,
    supabaseAnonKey: parsed.data.NEXT_PUBLIC_SUPABASE_ANON_KEY,
  };
}

export function getServerSupabaseEnv() {
  const parsed = serverEnvSchema.safeParse({
    NEXT_PUBLIC_SITE_URL: nonEmpty(process.env.NEXT_PUBLIC_SITE_URL),
    NEXT_PUBLIC_SUPABASE_URL: nonEmpty(process.env.NEXT_PUBLIC_SUPABASE_URL),
    NEXT_PUBLIC_SUPABASE_ANON_KEY: nonEmpty(
      process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY
    ),
    SUPABASE_SERVICE_ROLE_KEY: nonEmpty(process.env.SUPABASE_SERVICE_ROLE_KEY),
  });

  if (!parsed.success) {
    return {
      supabaseUrl: undefined,
      supabaseAnonKey: undefined,
      serviceRoleKey: undefined,
    };
  }

  return {
    supabaseUrl: parsed.data.NEXT_PUBLIC_SUPABASE_URL,
    supabaseAnonKey: parsed.data.NEXT_PUBLIC_SUPABASE_ANON_KEY,
    serviceRoleKey: parsed.data.SUPABASE_SERVICE_ROLE_KEY,
  };
}

export function isSupabaseConfigured(): boolean {
  const { supabaseUrl, supabaseAnonKey } = getPublicSupabaseEnv();
  return Boolean(supabaseUrl && supabaseAnonKey);
}
