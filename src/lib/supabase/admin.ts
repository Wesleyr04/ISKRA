import "server-only";
import { createClient } from "@supabase/supabase-js";
import { getServerSupabaseEnv } from "@/lib/env";

/**
 * Cliente privilegiado (service_role) estritamente SERVER-ONLY.
 * Nunca importar em componentes client nem expor em variáveis públicas.
 */
export function createSupabaseAdminClient() {
  const { supabaseUrl, serviceRoleKey } = getServerSupabaseEnv();

  if (!supabaseUrl || !serviceRoleKey) {
    return null;
  }

  return createClient(supabaseUrl, serviceRoleKey, {
    auth: {
      autoRefreshToken: false,
      persistSession: false,
    },
  });
}
