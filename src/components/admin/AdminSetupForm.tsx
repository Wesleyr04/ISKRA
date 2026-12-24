"use client";

import * as React from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { Eye, EyeOff, KeyRound, ShieldCheck } from "lucide-react";
import { IskraLogo } from "@/components/brand";
import { ADMIN_SETUP_MIN_PASSWORD_LENGTH } from "@/domain/schemas/admin-setup.schema";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";

export function AdminSetupForm() {
  const router = useRouter();
  const [email, setEmail] = React.useState("");
  const [password, setPassword] = React.useState("");
  const [confirmPassword, setConfirmPassword] = React.useState("");
  const [setupSecret, setSetupSecret] = React.useState("");
  const [showPassword, setShowPassword] = React.useState(false);
  const [showSecret, setShowSecret] = React.useState(false);
  const [loading, setLoading] = React.useState(false);
  const [error, setError] = React.useState<string | null>(null);

  const handleSubmit = async (event: React.FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setError(null);

    const normalizedEmail = email.trim().toLowerCase();
    if (!normalizedEmail) {
      setError("Informe o e-mail do administrador.");
      return;
    }
    if (password.length < ADMIN_SETUP_MIN_PASSWORD_LENGTH) {
      setError(
        `A senha deve ter pelo menos ${ADMIN_SETUP_MIN_PASSWORD_LENGTH} caracteres.`
      );
      return;
    }
    if (password !== confirmPassword) {
      setError("A confirmação de senha não confere.");
      return;
    }
    if (!setupSecret.trim()) {
      setError("Informe o código de ativação.");
      return;
    }

    setLoading(true);
    try {
      const res = await fetch("/api/admin/setup", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          email: normalizedEmail,
          password,
          confirmPassword,
          setupSecret: setupSecret.trim(),
        }),
      });

      const data = (await res.json().catch(() => null)) as {
        ok?: boolean;
        message?: string;
      } | null;

      if (!res.ok || !data?.ok) {
        setError(
          data?.message ??
            "Não foi possível concluir a ativação do administrador."
        );
        return;
      }

      // Inicia a sessão Supabase Auth automaticamente após ativação bem-sucedida
      const supabase = createSupabaseBrowserClient();
      if (supabase) {
        const { error: signInError } = await supabase.auth.signInWithPassword({
          email: normalizedEmail,
          password,
        });
        if (!signInError) {
          router.push("/admin");
          router.refresh();
          return;
        }
      }

      router.push("/admin/login?setup=ok");
      router.refresh();
    } catch {
      setError("Erro de conexão ao concluir a ativação. Tente novamente.");
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="flex min-h-screen flex-col items-center justify-center bg-[#0c0c0c] px-5 py-12 text-[#f4f1ea]">
      <div className="w-full max-w-md rounded-2xl border border-white/15 bg-[#111113] p-6 sm:p-9 space-y-7">
        <div className="space-y-4 border-b border-white/[0.08] pb-5">
          <IskraLogo variant="compact" tone="dark" size="sm" />
          <div className="space-y-1.5">
            <p className="inline-flex items-center gap-1.5 font-mono text-[11px] tracking-[0.18em] text-[#D0BD65] uppercase">
              <ShieldCheck className="size-3.5" aria-hidden="true" />
              <span>Ativação Única · Primeiro Acesso</span>
            </p>
            <h1 className="font-serif text-3xl text-[#F5F5F7]">
              Configurar administrador
            </h1>
            <p className="text-xs leading-relaxed text-[#8E8E93]">
              Defina o e-mail e a senha do primeiro administrador da ISKRA. Após
              a ativação, esta página será encerrada permanentemente.
            </p>
          </div>
        </div>

        <form onSubmit={handleSubmit} className="space-y-4" noValidate>
          <label className="block space-y-1.5 text-xs">
            <span className="font-medium text-[#F5F5F7]">E-mail *</span>
            <input
              type="email"
              autoComplete="email"
              required
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              disabled={loading}
              placeholder="admin@iskra.art.br"
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3.5 py-2.5 text-base text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none sm:text-sm"
            />
          </label>

          <div className="space-y-1.5 text-xs">
            <label
              htmlFor="admin-setup-password"
              className="block font-medium text-[#F5F5F7]"
            >
              Senha (mínimo {ADMIN_SETUP_MIN_PASSWORD_LENGTH} caracteres) *
            </label>
            <div className="relative">
              <input
                id="admin-setup-password"
                type={showPassword ? "text" : "password"}
                autoComplete="new-password"
                required
                minLength={ADMIN_SETUP_MIN_PASSWORD_LENGTH}
                maxLength={128}
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                disabled={loading}
                placeholder="Mínimo 12 caracteres"
                className="w-full rounded-lg border border-white/15 bg-[#09090B] py-2.5 pr-20 pl-3.5 text-base text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none sm:text-sm"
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

          <label className="block space-y-1.5 text-xs">
            <span className="font-medium text-[#F5F5F7]">
              Confirmar senha *
            </span>
            <input
              type={showPassword ? "text" : "password"}
              autoComplete="new-password"
              required
              minLength={ADMIN_SETUP_MIN_PASSWORD_LENGTH}
              maxLength={128}
              value={confirmPassword}
              onChange={(e) => setConfirmPassword(e.target.value)}
              disabled={loading}
              placeholder="Repita a senha"
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3.5 py-2.5 text-base text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none sm:text-sm"
            />
          </label>

          <div className="space-y-1.5 text-xs">
            <label
              htmlFor="admin-setup-secret"
              className="inline-flex items-center gap-1.5 font-medium text-[#F5F5F7]"
            >
              <KeyRound className="size-3.5 text-[#8E8E93]" aria-hidden="true" />
              <span>Código de ativação *</span>
            </label>
            <div className="relative">
              <input
                id="admin-setup-secret"
                type={showSecret ? "text" : "password"}
                autoComplete="off"
                required
                value={setupSecret}
                onChange={(e) => setSetupSecret(e.target.value)}
                disabled={loading}
                placeholder="Valor configurado em ISKRA_ADMIN_SETUP_SECRET"
                className="w-full rounded-lg border border-white/15 bg-[#09090B] py-2.5 pr-20 pl-3.5 font-mono text-base text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none sm:text-sm"
              />
              <button
                type="button"
                onClick={() => setShowSecret((prev) => !prev)}
                className="absolute top-1/2 right-2.5 inline-flex -translate-y-1/2 items-center gap-1 rounded px-2 py-1 font-mono text-[10px] text-[#8E8E93] uppercase hover:text-[#F5F5F7] cursor-pointer"
              >
                {showSecret ? "Ocultar" : "Mostrar"}
              </button>
            </div>
          </div>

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
            disabled={loading}
            className="w-full rounded-xl bg-white px-5 py-3 font-mono text-xs font-medium tracking-[0.14em] text-[#09090B] uppercase transition-opacity hover:opacity-90 disabled:opacity-40 cursor-pointer"
          >
            {loading ? "Ativando administrador..." : "Ativar administrador"}
          </button>
        </form>

        <div className="border-t border-white/[0.08] pt-4 text-center">
          <Link
            href="/admin/login"
            className="font-mono text-[11px] tracking-[0.14em] text-[#8E8E93] uppercase hover:text-[#F5F5F7]"
          >
            ← Voltar para o login
          </Link>
        </div>
      </div>
    </div>
  );
}
