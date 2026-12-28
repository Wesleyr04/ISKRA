"use client";

import * as React from "react";
import { useRouter } from "next/navigation";
import Link from "next/link";
import { Eye, EyeOff } from "lucide-react";
import { IskraLogo } from "@/components/brand";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";

export interface AdminLoginFormProps {
  supabaseConfigured: boolean;
  bootstrapAvailable?: boolean;
  setupCompleted?: boolean;
  passwordResetCompleted?: boolean;
}

export function AdminLoginForm({
  supabaseConfigured,
  bootstrapAvailable = false,
  setupCompleted = false,
  passwordResetCompleted = false,
}: AdminLoginFormProps) {
  const router = useRouter();
  const [mode, setMode] = React.useState<"login" | "forgot">("login");
  const [email, setEmail] = React.useState("");
  const [password, setPassword] = React.useState("");
  const [showPassword, setShowPassword] = React.useState(false);
  const [error, setError] = React.useState<string | null>(null);
  const [notice, setNotice] = React.useState<string | null>(null);
  const [loading, setLoading] = React.useState(false);

  const handleSubmit = async (event: React.FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setError(null);
    setNotice(null);

    if (!supabaseConfigured) {
      setError(
        "Configure primeiro as variáveis do projeto Supabase exclusivo do ISKRA em .env.local."
      );
      return;
    }

    const normalizedEmail = email.trim().toLowerCase();
    const supabase = createSupabaseBrowserClient();
    if (!supabase) {
      setError("Cliente Supabase indisponível no ambiente atual.");
      return;
    }

    if (mode === "forgot") {
      if (!normalizedEmail || !normalizedEmail.includes("@")) {
        setError("Informe um endereço de e-mail válido para recuperação.");
        return;
      }

      setLoading(true);
      try {
        const redirectTo =
          typeof window !== "undefined"
            ? `${window.location.origin}/admin/reset-password`
            : "/admin/reset-password";
        await supabase.auth.resetPasswordForEmail(normalizedEmail, {
          redirectTo,
        });
        // Mensagem neutra anti-enumeração: nunca revela se o e-mail existe ou não
        setNotice(
          "Se o e-mail informado estiver vinculado a uma conta administrativa, você receberá um link para redefinir sua senha em instantes."
        );
      } catch {
        setError(
          "Não foi possível solicitar a recuperação de senha agora. Tente novamente."
        );
      } finally {
        setLoading(false);
      }
      return;
    }

    if (!normalizedEmail || !password) {
      setError("Informe e-mail e senha para entrar.");
      return;
    }

    setLoading(true);
    try {
      const { data: authData, error: signInError } =
        await supabase.auth.signInWithPassword({
          email: normalizedEmail,
          password,
        });

      if (signInError || !authData?.user) {
        setError("Credenciais inválidas ou acesso não autorizado.");
        return;
      }

      // Valida explicitamente se a conta autenticada possui perfil staff ativo em public.profiles
      const { data: profile, error: profileError } = await supabase
        .from("profiles")
        .select("role, is_active")
        .eq("id", authData.user.id)
        .maybeSingle();

      const hasStaffRole =
        !profileError &&
        Boolean(profile?.is_active) &&
        (profile?.role === "admin" || profile?.role === "editor");

      if (!hasStaffRole) {
        await supabase.auth.signOut().catch(() => {});
        setError("Esta conta não possui permissão administrativa ativa.");
        return;
      }

      router.push("/admin");
      router.refresh();
    } catch {
      setError("Não foi possível validar sua sessão agora. Tente novamente.");
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="flex min-h-screen flex-col items-center justify-center bg-[#0c0c0c] px-5 py-12 text-[#f4f1ea]">
      <div className="w-full max-w-md rounded-2xl border border-white/15 bg-[#111113] p-6 sm:p-9 space-y-7">
        <div className="space-y-4 border-b border-white/[0.08] pb-5">
          <IskraLogo variant="compact" tone="dark" size="sm" />
          <div>
            <p className="font-mono text-[11px] tracking-[0.18em] text-[#ff4d2e] uppercase">
              Painel Administrativo · RBAC
            </p>
            <h1 className="mt-1 font-serif text-3xl text-[#F5F5F7]">
              Acesso editorial restrito
            </h1>
          </div>
        </div>

        {setupCompleted ? (
          <div
            role="status"
            className="rounded-xl border border-emerald-400/35 bg-emerald-500/10 px-4 py-3 font-mono text-xs text-emerald-200"
          >
            Administrador ativado com sucesso. Entre com o e-mail e a senha
            cadastrados.
          </div>
        ) : null}

        {passwordResetCompleted ? (
          <div
            role="status"
            className="rounded-xl border border-emerald-400/35 bg-emerald-500/10 px-4 py-3 font-mono text-xs text-emerald-200"
          >
            Senha redefinida com sucesso. Entre com sua nova senha.
          </div>
        ) : null}

        {!supabaseConfigured ? (
          <div
            role="status"
            className="rounded-xl border border-[#D0BD65]/35 bg-[#D0BD65]/10 p-4 text-xs leading-relaxed text-[#F5F5F7] space-y-2"
          >
            <p className="font-mono text-[11px] font-medium tracking-[0.14em] text-[#D0BD65] uppercase">
              Infraestrutura Supabase pendente
            </p>
            <p>
              As migrations SQL, RLS, RBAC e o painel administrativo já estão
              implementados no repositório, mas nenhuma credencial Supabase foi
              configurada em <code>.env.local</code>.
            </p>
          </div>
        ) : null}

        <form onSubmit={handleSubmit} className="space-y-4" noValidate>
          <label className="block space-y-1.5 text-xs">
            <span className="font-medium text-[#F5F5F7]">
              E-mail da equipe
            </span>
            <input
              type="email"
              autoComplete="email"
              placeholder="curadoria@iskra.art.br"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              disabled={!supabaseConfigured || loading}
              required
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3.5 py-2.5 text-base text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none disabled:opacity-50 sm:text-sm"
            />
          </label>

          {mode === "login" ? (
            <div className="space-y-1.5 text-xs">
              <div className="flex items-center justify-between gap-2">
                <label
                  htmlFor="admin-login-password"
                  className="block font-medium text-[#F5F5F7]"
                >
                  Senha
                </label>
                <button
                  type="button"
                  onClick={() => {
                    setMode("forgot");
                    setError(null);
                    setNotice(null);
                  }}
                  className="font-mono text-[10px] tracking-[0.12em] text-[#8E8E93] uppercase hover:text-[#F5F5F7] cursor-pointer"
                >
                  Esqueci minha senha
                </button>
              </div>
              <div className="relative">
                <input
                  id="admin-login-password"
                  type={showPassword ? "text" : "password"}
                  autoComplete="current-password"
                  placeholder="••••••••••••"
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  disabled={!supabaseConfigured || loading}
                  required
                  className="w-full rounded-lg border border-white/15 bg-[#09090B] py-2.5 pr-20 pl-3.5 text-base text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none disabled:opacity-50 sm:text-sm"
                />
                <button
                  type="button"
                  onClick={() => setShowPassword((prev) => !prev)}
                  className="absolute top-1/2 right-2.5 inline-flex -translate-y-1/2 items-center gap-1 rounded px-2 py-1 font-mono text-[10px] text-[#8E8E93] uppercase hover:text-[#F5F5F7] cursor-pointer"
                >
                  {showPassword ? (
                    <>
                      <EyeOff className="size-3.5" aria-hidden="true" />
                      <span>Ocultar</span>
                    </>
                  ) : (
                    <>
                      <Eye className="size-3.5" aria-hidden="true" />
                      <span>Mostrar</span>
                    </>
                  )}
                </button>
              </div>
            </div>
          ) : (
            <p className="text-xs leading-relaxed text-[#8E8E93]">
              Informe o e-mail da sua conta administrativa para receber o link
              de redefinição de senha.
            </p>
          )}

          {notice ? (
            <p
              role="status"
              className="rounded-lg border border-emerald-400/35 bg-emerald-500/10 px-3.5 py-2.5 font-mono text-xs text-emerald-200"
            >
              {notice}
            </p>
          ) : null}

          {error ? (
            <p
              role="alert"
              className="rounded-lg border border-red-400/40 bg-red-500/10 px-3.5 py-2.5 font-mono text-xs text-red-200"
            >
              {error}
            </p>
          ) : null}

          <button
            type="submit"
            disabled={!supabaseConfigured || loading}
            className="w-full rounded-xl bg-white px-5 py-3 font-mono text-xs font-medium tracking-[0.14em] text-[#09090B] uppercase transition-opacity hover:opacity-90 disabled:opacity-40 cursor-pointer"
          >
            {mode === "forgot"
              ? loading
                ? "Enviando link..."
                : "Enviar link de redefinição"
              : loading
                ? "Verificando sessão..."
                : "Entrar no painel"}
          </button>

          {mode === "forgot" ? (
            <button
              type="button"
              onClick={() => {
                setMode("login");
                setError(null);
                setNotice(null);
              }}
              className="w-full py-1 font-mono text-[11px] tracking-[0.14em] text-[#8E8E93] uppercase hover:text-[#F5F5F7] cursor-pointer"
            >
              ← Voltar para o login
            </button>
          ) : null}
        </form>

        {bootstrapAvailable ? (
          <div className="border-t border-white/[0.08] pt-4 text-center">
            <Link
              href="/admin/setup"
              className="font-mono text-[11px] tracking-[0.12em] text-[#D0BD65] hover:underline"
            >
              Primeiro acesso? Configurar administrador
            </Link>
          </div>
        ) : null}

        <div className="border-t border-white/[0.08] pt-4 text-center">
          <Link
            href="/"
            className="font-mono text-[11px] tracking-[0.14em] text-[#8E8E93] uppercase hover:text-[#F5F5F7]"
          >
            ← Voltar para a ISKRA pública
          </Link>
        </div>
      </div>
    </div>
  );
}
