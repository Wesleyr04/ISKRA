import * as React from "react";
import type { Metadata } from "next";
import { connection } from "next/server";
import { redirect } from "next/navigation";
import { AdminLoginForm } from "@/components/admin/AdminLoginForm";
import { isAdminBootstrapAvailable } from "@/services/admin-setup.service";
import { getCurrentStaffSession } from "@/services/auth.service";

export const metadata: Metadata = {
  title: "Login Administrativo",
  robots: { index: false, follow: false },
};

async function AdminLoginContent({
  searchParamsPromise,
}: {
  searchParamsPromise: Promise<{ setup?: string; reset?: string }>;
}) {
  await connection();
  const [session, bootstrapAvailable, sp] = await Promise.all([
    getCurrentStaffSession(),
    isAdminBootstrapAvailable(),
    searchParamsPromise,
  ]);

  if (session.user) {
    redirect("/admin");
  }

  return (
    <AdminLoginForm
      supabaseConfigured={session.supabaseConfigured}
      bootstrapAvailable={bootstrapAvailable}
      setupCompleted={sp?.setup === "ok"}
      passwordResetCompleted={sp?.reset === "ok"}
    />
  );
}

export default function AdminLoginPage({
  searchParams,
}: {
  searchParams: Promise<{ setup?: string; reset?: string }>;
}) {
  return (
    <React.Suspense
      fallback={
        <div className="flex min-h-screen items-center justify-center bg-[#0c0c0c] font-mono text-xs tracking-[0.16em] text-[#8E8E93] uppercase">
          Verificando sessão...
        </div>
      }
    >
      <AdminLoginContent searchParamsPromise={searchParams} />
    </React.Suspense>
  );
}
