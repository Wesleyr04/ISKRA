"use client";

import * as React from "react";

/**
 * Intercepta links de recuperação de senha do Supabase Auth que aterrissem na
 * raiz (`/#access_token=...&type=recovery` ou `/?type=recovery&token_hash=...`)
 * e encaminha imediatamente para `/admin/reset-password` preservando o hash/query.
 */
export function SupabaseRecoveryRedirect() {
  React.useEffect(() => {
    if (typeof window === "undefined") return;
    if (window.location.pathname === "/admin/reset-password") return;

    const hash = window.location.hash || "";
    const search = window.location.search || "";

    const hasHashRecovery =
      hash.includes("type=recovery") && hash.includes("access_token=");
    const hasQueryRecovery =
      search.includes("type=recovery") &&
      (search.includes("token_hash=") || search.includes("code="));

    if (hasHashRecovery || hasQueryRecovery) {
      window.location.replace(`/admin/reset-password${search}${hash}`);
    }
  }, []);

  return null;
}
