import "server-only";
import { createSupabaseServerClient } from "@/lib/supabase/server";
import { isSupabaseConfigured } from "@/lib/env";
import {
  hasRequiredRole,
  type AppRole,
  type StaffUser,
} from "@/domain/types/auth";

export class AuthGuardError extends Error {
  readonly code: "NOT_CONFIGURED" | "UNAUTHENTICATED" | "FORBIDDEN";

  constructor(
    code: "NOT_CONFIGURED" | "UNAUTHENTICATED" | "FORBIDDEN",
    message: string
  ) {
    super(message);
    this.code = code;
    this.name = "AuthGuardError";
  }
}

export interface StaffSessionState {
  readonly supabaseConfigured: boolean;
  readonly user: StaffUser | null;
}

/**
 * Resolve o usuário administrativo autenticado validando sessão no Supabase Auth
 * e papel ativo (`admin` ou `editor`) na tabela `public.profiles`.
 * Nunca confia em dados vindos do navegador.
 */
export async function getCurrentStaffSession(): Promise<StaffSessionState> {
  if (!isSupabaseConfigured()) {
    return {
      supabaseConfigured: false,
      user: null,
    };
  }

  const supabase = await createSupabaseServerClient();
  if (!supabase) {
    return {
      supabaseConfigured: false,
      user: null,
    };
  }

  const {
    data: { user },
    error: authError,
  } = await supabase.auth.getUser();

  if (authError || !user) {
    return {
      supabaseConfigured: true,
      user: null,
    };
  }

  const { data: profile, error: profileError } = await supabase
    .from("profiles")
    .select("id, role, display_name, is_active")
    .eq("id", user.id)
    .maybeSingle();

  if (
    profileError ||
    !profile ||
    !profile.is_active ||
    (profile.role !== "admin" && profile.role !== "editor")
  ) {
    return {
      supabaseConfigured: true,
      user: null,
    };
  }

  return {
    supabaseConfigured: true,
    user: {
      id: profile.id,
      email: user.email ?? "",
      displayName: profile.display_name,
      role: profile.role as AppRole,
    },
  };
}

/**
 * Guard obrigatório para Server Actions e Route Handlers administrativos.
 */
export async function requireStaffRole(
  allowedRoles: readonly AppRole[] = ["admin", "editor"]
): Promise<StaffUser> {
  const session = await getCurrentStaffSession();

  if (!session.supabaseConfigured) {
    throw new AuthGuardError(
      "NOT_CONFIGURED",
      "Projeto Supabase exclusivo do ISKRA ainda não configurado no ambiente (.env.local)."
    );
  }

  if (!session.user) {
    throw new AuthGuardError(
      "UNAUTHENTICATED",
      "Autenticação obrigatória para executar esta operação administrativa."
    );
  }

  if (!hasRequiredRole(session.user.role, allowedRoles)) {
    throw new AuthGuardError(
      "FORBIDDEN",
      "Seu perfil não possui permissão RBAC suficiente para esta ação."
    );
  }

  return session.user;
}
