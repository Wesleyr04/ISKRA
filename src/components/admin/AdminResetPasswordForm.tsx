"use client";

import * as React from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { Eye, EyeOff } from "lucide-react";
import { IskraLogo } from "@/components/brand";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";

export interface AdminResetPasswordFormProps {
  supabaseConfigured: boolean;
}

type RecoveryStatus = "checking" | "ready" | "invalid";

function stripRecoveryParamsFromUrl() {
  if (typeof window === "undefined") return;
  try {
    window.history.replaceState(null, "", "/admin/reset-password");
  } catch {
    // Ignora em ambientes de teste sem history completo
  }
}

export function AdminResetPasswordForm({
  supabaseConfigured,
}: AdminResetPasswordFormProps) {
  const router = useRouter();
  const [status, setStatus] = React.useState<RecoveryStatus>(
    supabaseConfigured ? "checking" : "invalid"
  );
  const [statusError, setStatusError] = React.useState<string | null>(
    supabaseConfigured
      ? null
      : "Supabase não configurado no ambiente atual."
  );
  const [password, setPassword] = React.useState("");
  const [confirmPassword, setConfirmPassword] = React.useState("");
  const [showPassword, setShowPassword] = React.useState(false);
  const [error, setError] = React.useState<string | null>(null);
  const [submitting, setSubmitting] = React.useState(false);

  React.useEffect(() => {
    if (!supabaseConfigured) return;

    let cancelled = false;
    let unsubscribe: (() => void) | undefined;

    const establishRecoverySession = async () => {
      const supabase = createSupabaseBrowserClient();
      if (!supabase) {
        if (!cancelled) {
          setStatus("invalid");
          setStatusError("Cliente Supabase indisponível no ambiente atual.");
        }
        return;
      }

      const { data: authSub } = supabase.auth.onAuthStateChange((event) => {
        if (cancelled) return;
        if (event === "PASSWORD_RECOVERY" || event === "SIGNED_IN") {
          setStatus("ready");
          setStatusError(null);
        }
      });
      unsubscribe = () => authSub?.subscription?.unsubscribe();

      try {
        const searchParams = new URLSearchParams(window.location.search);
        const rawHash = window.location.hash.replace(/^#/, "");
        const hashParams = new URLSearchParams(rawHash);

        const hashError =
          hashParams.get("error_description") ?? searchParams.get("error_description");
        if (hashError) {
          if (!cancelled) {
            setStatus("invalid");
            setStatusError(
              "O link de recuperação expirou ou já foi utilizado. Solicite um novo link em /admin/login."
            );
          }
          stripRecoveryParamsFromUrl();
          return;
        }

        // 1. Fluxo implícito (#access_token=...&refresh_token=...&type=recovery)
        const accessToken = hashParams.get("access_token");
        const refreshToken = hashParams.get("refresh_token");
        if (accessToken && refreshToken) {
          const { error: setSessionErr } = await supabase.auth.setSession({
            access_token: accessToken,
            refresh_token: refreshToken,
          });
          stripRecoveryParamsFromUrl();
          if (setSessionErr) {
            if (!cancelled) {
              setStatus("invalid");
              setStatusError(
                "Não foi possível validar o token de recuperação. Solicite um novo link."
              );
            }
            return;
          }
          if (!cancelled) setStatus("ready");
          return;
        }

        // 2. Fluxo PKCE (?code=...)
        const code = searchParams.get("code");
        if (code) {
          const { error: exchangeErr } =
            await supabase.auth.exchangeCodeForSession(code);
          stripRecoveryParamsFromUrl();
          if (exchangeErr) {
            if (!cancelled) {
              setStatus("invalid");
              setStatusError(
                "O código de recuperação expirou ou é inválido. Solicite um novo link."
              );
            }
            return;
          }
          if (!cancelled) setStatus("ready");
          return;
        }

        // 3. Fluxo token_hash (?token_hash=...&type=recovery)
        const tokenHash = searchParams.get("token_hash");
        const otpType = searchParams.get("type");
        if (tokenHash && otpType === "recovery") {
          const { error: verifyErr } = await supabase.auth.verifyOtp({
            token_hash: tokenHash,
            type: "recovery",
          });
          stripRecoveryParamsFromUrl();
          if (verifyErr) {
            if (!cancelled) {
              setStatus("invalid");
              setStatusError(
                "Link de recuperação inválido ou expirado. Solicite um novo link."
              );
            }
            return;
          }
          if (!cancelled) setStatus("ready");
          return;
        }

        // 4. Sessão já absorvida automaticamente pelo SDK
        const {
          data: { session },
        } = await supabase.auth.getSession();
        if (!cancelled) {
          if (session?.user) {
            setStatus("ready");
          } else {
            setStatus("invalid");
            setStatusError(
              "Nenhum link de recuperação ativo foi encontrado. Solicite um novo link na tela de login."
            );
          }
        }
      } catch {
        if (!cancelled) {
          setStatus("invalid");
          setStatusError(
            "Não foi possível validar seu link de recuperação agora. Solicite um novo link."
          );
        }
      }
    };

    void establishRecoverySession();

    return () => {
      cancelled = true;
      unsubscribe?.();
    };
  }, [supabaseConfigured]);

  const handleSubmit = async (e: React.FormEvent<HTMLFormElement>) => {
    e.preventDefault();
    setError(null);

    if (password.length < 10) {
      setError("A nova senha deve ter pelo menos 10 caracteres.");
      return;
    }
    if (password !== confirmPassword) {
      setError("A confirmação da senha não confere.");
      return;
    }

    const supabase = createSupabaseBrowserClient();
    if (!supabase) {
      setError("Cliente Supabase indisponível no ambiente atual.");
      return;
    }

    setSubmitting(true);
    try {
      const { error: updateErr } = await supabase.auth.updateUser({ password });
      if (updateErr) {
        setError(
          "Não foi possível atualizar a senha. O link pode ter expirado — solicite um novo."
        );
        return;
      }

      // Encerra sessão temporária de recuperação e força login limpo com a nova senha
      await supabase.auth.signOut().catch(() => {});
      router.push("/admin/login?reset=ok");
      router.refresh();
    } catch {
      setError("Erro inesperado ao salvar a nova senha. Tente novamente.");
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <div className="flex min-h-screen flex-col items-center justify-center bg-[#0c0c0c] px-5 py-12 text-[#f4f1ea]">
      <div className="w-full max-w-md rounded-none border border-[#222222] bg-[#111111] p-6 sm:p-9 space-y-7">
        <div className="space-y-4 border-b border-[#222222] pb-5">
          <IskraLogo variant="compact" tone="dark" size="sm" />
          <div>
            <p className="font-mono text-[11px] tracking-[0.18em] text-[#d9483b] uppercase">
              Painel Administrativo · Recuperação
            </p>
            <h1 className="mt-1 font-serif text-3xl text-[#f4f1ea]">
              Definir nova senha
            </h1>
          </div>
        </div>

        {status === "checking" ? (
          <p
            role="status"
            className="font-mono text-xs tracking-[0.14em] text-[#f4f1ea]/65 uppercase"
          >
            Validando link de recuperação...
          </p>
        ) : status === "invalid" ? (
          <div className="space-y-4">
            <p
              role="alert"
              className="border border-[#d9483b]/50 bg-[#d9483b]/10 px-3.5 py-3 font-mono text-xs leading-relaxed text-[#f4f1ea]"
            >
              {statusError ??
                "Link de recuperação inválido ou expirado. Solicite um novo link."}
            </p>
            <Link
              href="/admin/login"
              className="block w-full border border-[#222222] bg-[#0b0b0b] px-5 py-3 text-center font-mono text-xs tracking-[0.14em] text-[#f4f1ea] uppercase transition hover:border-[#d9483b] hover:text-white"
            >
              Ir para o login administrativo
            </Link>
          </div>
        ) : (
          <form onSubmit={handleSubmit} className="space-y-4" noValidate>
            <div className="space-y-1.5 text-xs">
              <label
                htmlFor="admin-new-password"
                className="block font-medium text-[#f4f1ea]"
              >
                Nova senha (mínimo 10 caracteres)
              </label>
              <div className="relative">
                <input
                  id="admin-new-password"
                  type={showPassword ? "text" : "password"}
                  autoComplete="new-password"
                  placeholder="••••••••••••"
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  disabled={submitting}
                  required
                  className="w-full rounded-none border border-[#222222] bg-[#0b0b0b] py-2.5 pr-20 pl-3.5 text-base text-[#f4f1ea] placeholder:text-[#f4f1ea]/30 focus:border-[#f4f1ea]/60 focus:outline-none sm:text-sm"
                />
                <button
                  type="button"
                  onClick={() => setShowPassword((prev) => !prev)}
                  className="absolute top-1/2 right-2.5 inline-flex -translate-y-1/2 items-center gap-1 px-2 py-1 font-mono text-[10px] text-[#f4f1ea]/55 uppercase hover:text-white cursor-pointer"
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

            <div className="space-y-1.5 text-xs">
              <label
                htmlFor="admin-confirm-password"
                className="block font-medium text-[#f4f1ea]"
              >
                Confirmar nova senha
              </label>
              <input
                id="admin-confirm-password"
                type={showPassword ? "text" : "password"}
                autoComplete="new-password"
                placeholder="••••••••••••"
                value={confirmPassword}
                onChange={(e) => setConfirmPassword(e.target.value)}
                disabled={submitting}
                required
                className="w-full rounded-none border border-[#222222] bg-[#0b0b0b] px-3.5 py-2.5 text-base text-[#f4f1ea] placeholder:text-[#f4f1ea]/30 focus:border-[#f4f1ea]/60 focus:outline-none sm:text-sm"
              />
            </div>

            {error ? (
              <p
                role="alert"
                className="border border-[#d9483b]/60 bg-[#d9483b]/10 px-3.5 py-2.5 font-mono text-xs text-[#f4f1ea]"
              >
                {error}
              </p>
            ) : null}

            <button
              type="submit"
              disabled={submitting}
              className="w-full rounded-none bg-white px-5 py-3 font-mono text-xs font-medium tracking-[0.14em] text-[#0b0b0b] uppercase transition-opacity hover:opacity-90 disabled:opacity-40 cursor-pointer"
            >
              {submitting ? "Salvando nova senha..." : "Salvar nova senha"}
            </button>
          </form>
        )}

        <div className="border-t border-[#222222] pt-4 text-center">
          <Link
            href="/admin/login"
            className="font-mono text-[11px] tracking-[0.14em] text-[#f4f1ea]/55 uppercase hover:text-white"
          >
            ← Voltar para o login
          </Link>
        </div>
      </div>
    </div>
  );
}
