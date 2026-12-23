/**
 * Utilitário isomórfico (seguro em Server e Client Components) para normalizar
 * slugs de vulgo e evitar links quebrados (`/vulgo/undefined`) em registros legados.
 */
export function normalizeVulgoSlugClient(raw: string): string {
  return raw
    .trim()
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9\s-]/g, "")
    .replace(/[\s_-]+/g, "-")
    .replace(/^-+|-+$/g, "");
}

export function resolveSafeVulgoSlug(
  vulgoSlug?: string | null,
  vulgo?: string | null
): string | null {
  const fromSlug =
    typeof vulgoSlug === "string" ? normalizeVulgoSlugClient(vulgoSlug) : "";
  if (fromSlug.length >= 2) return fromSlug;

  const fromName =
    typeof vulgo === "string" ? normalizeVulgoSlugClient(vulgo) : "";
  if (fromName.length >= 2) return fromName;

  return null;
}
