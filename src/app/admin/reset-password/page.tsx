import * as React from "react";
import type { Metadata } from "next";
import { connection } from "next/server";
import { AdminResetPasswordForm } from "@/components/admin/AdminResetPasswordForm";
import { isSupabaseConfigured } from "@/lib/env";

export const metadata: Metadata = {
  title: "Redefinir Senha Administrativa",
  robots: { index: false, follow: false },
};

async function AdminResetPasswordContent() {
  await connection();
  return <AdminResetPasswordForm supabaseConfigured={isSupabaseConfigured()} />;
}

export default function AdminResetPasswordPage() {
  return (
    <React.Suspense
      fallback={
        <div className="flex min-h-screen items-center justify-center bg-[#0c0c0c] font-mono text-xs tracking-[0.16em] text-[#8E8E93] uppercase">
          Validando link de recuperação...
        </div>
      }
    >
      <AdminResetPasswordContent />
    </React.Suspense>
  );
}
