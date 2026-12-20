import { NextResponse } from "next/server";
import { AuthGuardError } from "@/services/auth.service";
import { AdminV4ServiceError } from "@/services/admin-v4.service";
import { CirculationServiceError } from "@/services/circulation.service";

export const ADMIN_NO_STORE_HEADERS = {
  "Cache-Control": "no-store, no-cache, must-revalidate",
} as const;

export function adminErrorResponse(err: unknown, fallbackMessage: string) {
  if (err instanceof AuthGuardError) {
    const status =
      err.code === "NOT_CONFIGURED"
        ? 503
        : err.code === "UNAUTHENTICATED"
          ? 401
          : 403;
    return NextResponse.json(
      { error: err.code, message: err.message },
      { status, headers: ADMIN_NO_STORE_HEADERS }
    );
  }

  if (err instanceof AdminV4ServiceError || err instanceof CirculationServiceError) {
    return NextResponse.json(
      { error: err.code, message: err.message },
      { status: err.status, headers: ADMIN_NO_STORE_HEADERS }
    );
  }

  return NextResponse.json(
    { error: "ADMIN_OPERATION_FAILED", message: fallbackMessage },
    { status: 500, headers: ADMIN_NO_STORE_HEADERS }
  );
}
