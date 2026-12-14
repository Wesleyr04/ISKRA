import * as React from "react";
import type { Metadata } from "next";
import { connection } from "next/server";
import { redirect } from "next/navigation";
import { AdminLoginForm } from "@/components/admin/AdminLoginForm";
import { getCurrentStaffSession } from "@/services/auth.service";

export const metadata: Metadata = {
  title: "Login Administrativo",
  robots: { index: false, follow: false },
};

async function AdminLoginContent() {
  await connection();
  const session = await getCurrentStaffSession();

  if (session.user) {
    redirect("/admin");
  }

  return <AdminLoginForm supabaseConfigured={session.supabaseConfigured} />;
}

export default function AdminLoginPage() {
  return (
    <React.Suspense
      fallback={
        <div className="flex min-h-screen items-center justify-center bg-paper font-tech text-xs tracking-[0.16em] text-muted-foreground uppercase">
          Verificando sessão...
        </div>
      }
    >
      <AdminLoginContent />
    </React.Suspense>
  );
}
