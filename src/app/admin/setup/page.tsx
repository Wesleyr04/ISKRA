import * as React from "react";
import type { Metadata } from "next";
import { redirect } from "next/navigation";
import { connection } from "next/server";
import { AdminSetupForm } from "@/components/admin/AdminSetupForm";
import { isAdminBootstrapAvailable } from "@/services/admin-setup.service";
import { getCurrentStaffSession } from "@/services/auth.service";

export const metadata: Metadata = {
  title: "Configurar Administrador",
  robots: { index: false, follow: false },
};

async function AdminSetupContent() {
  await connection();
  const session = await getCurrentStaffSession();
  if (session.user) {
    redirect("/admin");
  }

  const available = await isAdminBootstrapAvailable();
  if (!available) {
    redirect("/admin/login");
  }

  return <AdminSetupForm />;
}

export default function AdminSetupPage() {
  return (
    <React.Suspense
      fallback={
        <div className="flex min-h-screen items-center justify-center bg-[#0c0c0c] font-mono text-xs tracking-[0.16em] text-[#8E8E93] uppercase">
          Verificando configuração...
        </div>
      }
    >
      <AdminSetupContent />
    </React.Suspense>
  );
}
