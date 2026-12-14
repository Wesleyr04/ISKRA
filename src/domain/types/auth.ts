export type AppRole = "admin" | "editor";

export type AdminModule =
  | "dashboard"
  | "editorial"
  | "notes"
  | "artists"
  | "moderation"
  | "gallery"
  | "orders";

const MODULE_ROLES: Record<AdminModule, readonly AppRole[]> = {
  dashboard: ["admin", "editor"],
  editorial: ["admin", "editor"],
  notes: ["admin", "editor"],
  artists: ["admin", "editor"],
  moderation: ["admin", "editor"],
  gallery: ["admin"],
  orders: ["admin"],
};

export interface StaffUser {
  readonly id: string;
  readonly email: string;
  readonly displayName: string;
  readonly role: AppRole;
}

export function canAccessAdminModule(
  role: AppRole | null | undefined,
  module: AdminModule
): boolean {
  if (!role) return false;
  return MODULE_ROLES[module].includes(role);
}

export function hasRequiredRole(
  role: AppRole | null | undefined,
  allowedRoles: readonly AppRole[]
): boolean {
  if (!role) return false;
  return allowedRoles.includes(role);
}
