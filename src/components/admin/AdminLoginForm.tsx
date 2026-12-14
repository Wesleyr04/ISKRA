"use client";

import * as React from "react";
import { useRouter } from "next/navigation";
import Link from "next/link";
import { IskraLogo } from "@/components/brand";
import { Button, Input } from "@/components/ui";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";

export interface AdminLoginFormProps {
  supabaseConfigured: boolean;
}

export function AdminLoginForm({ supabaseConfigured }: AdminLoginFormProps) {
  const router = useRouter();
  const [email, setEmail] = React.useState("");
  const [password, setPassword] = React.useState("");
  const [error, setError] = React.useState<string | null>(null);
  const [loading, setLoading] = React.useState(false);

  const handleSubmit = async (event: React.FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setError(null);

    if (!supabaseConfigured) {
      setError(
        "Configure primeiro as variáveis do projeto Supabase exclusivo do ISKRA em .env.local."
      );
      return;
    }

    const supabase = createSupabaseBrowserClient();
    if (!supabase) {
      setError("Cliente Supabase indisponível no ambiente atual.");
      return;
    }

    setLoading(true);
    try {
      const { error: signInError } = await supabase.auth.signInWithPassword({
        email: email.trim(),
        password,
      });

      if (signInError) {
        setError("Credenciais inválidas ou acesso não autorizado.");
        return;
      }

      router.push("/admin");
      router.refresh();
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="flex min-h-screen flex-col items-center justify-center bg-paper px-5 py-12">
      <div className="w-full max-w-md border border-charcoal bg-surface-elevated p-8 sm:p-10 space-y-8">
        <div className="space-y-4 border-b border-stone pb-6">
          <IskraLogo variant="horizontal" tone="light" size="md" />
          <div>
            <p className="type-meta text-oxide">Painel Administrativo · RBAC</p>
            <h1 className="mt-1 font-serif text-3xl text-charcoal">
              Acesso editorial restrito
            </h1>
          </div>
        </div>

        {!supabaseConfigured ? (
          <div
            role="status"
            className="border-l-[3px] border-oxide bg-surface p-4 text-sm leading-relaxed text-charcoal space-y-2"
          >
            <p className="font-tech text-[11px] font-medium tracking-[0.14em] text-oxide uppercase">
              Infraestrutura Supabase pendente
            </p>
            <p>
              As migrations SQL, RLS, RBAC e o painel administrativo já estão
              implementados no repositório, mas nenhuma credencial Supabase foi
              configurada em <code>.env.local</code>.
            </p>
            <p className="text-xs text-muted-foreground">
              Crie um projeto Supabase exclusivo para o ISKRA, aplique as
              migrations em <code>supabase/migrations/</code> e preencha as
              variáveis documentadas em <code>.env.example</code>.
            </p>
          </div>
        ) : null}

        <form onSubmit={handleSubmit} className="space-y-5" noValidate>
          <Input
            label="E-mail da equipe"
            type="email"
            autoComplete="email"
            placeholder="curadoria@iskra.art.br"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            disabled={!supabaseConfigured || loading}
            required
          />

          <Input
            label="Senha"
            type="password"
            autoComplete="current-password"
            placeholder="••••••••"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            disabled={!supabaseConfigured || loading}
            required
          />

          {error ? (
            <p role="alert" className="font-sans text-xs text-oxide">
              {error}
            </p>
          ) : null}

          <Button
            type="submit"
            variant="primary"
            size="lg"
            className="w-full"
            disabled={!supabaseConfigured || loading}
          >
            {loading ? "Verificando sessão..." : "Entrar no painel"}
          </Button>
        </form>

        <div className="border-t border-stone/70 pt-4 text-center">
          <Link
            href="/"
            className="font-tech text-[11px] tracking-[0.14em] text-muted-foreground uppercase hover:text-charcoal"
          >
            ← Voltar para a ISKRA pública
          </Link>
        </div>
      </div>
    </div>
  );
}
