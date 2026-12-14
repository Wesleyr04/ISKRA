import * as React from "react";
import type { Metadata } from "next";
import { connection } from "next/server";
import { redirect } from "next/navigation";
import { AdminShell } from "@/components/admin/AdminShell";
import { getCurrentStaffSession } from "@/services/auth.service";

export const metadata: Metadata = {
  title: "Administração",
  robots: { index: false, follow: false },
};

async function ProtectedAdminContainer({
  children,
}: {
  children: React.ReactNode;
}) {
  await connection();
  const session = await getCurrentStaffSession();

  // Zero Trust: sem sessão staff válida (ou sem Supabase configurado), nunca libera o painel.
  if (!session.supabaseConfigured || !session.user) {
    redirect("/admin/login");
  }

  return <AdminShell user={session.user}>{children}</AdminShell>;
}

export default function AdminPanelLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <React.Suspense
      fallback={
        <div className="flex min-h-screen items-center justify-center bg-paper font-tech text-xs tracking-[0.16em] text-muted-foreground uppercase">
          Validando permissões...
        </div>
      }
    >
      <ProtectedAdminContainer>{children}</ProtectedAdminContainer>
    </React.Suspense>
  );
}
