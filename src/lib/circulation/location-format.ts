const GENERIC_MUNICIPAL_SLUGS = new Set(["area-municipal"]);
const GENERIC_MUNICIPAL_NAMES = new Set(["área municipal", "area municipal"]);

/**
 * Identifica se o bairro informado corresponde ao fallback técnico municipal
 * (quando a cidade não possui subdivisão por bairro ou foi publicada em nível municipal).
 */
export function isGenericMunicipalNeighborhood(params: {
  readonly name?: string | null;
  readonly slug?: string | null;
}): boolean {
  const slug = params.slug?.trim().toLowerCase() ?? "";
  if (slug && GENERIC_MUNICIPAL_SLUGS.has(slug)) {
    return true;
  }
  const name = params.name?.trim().toLowerCase() ?? "";
  return Boolean(name && GENERIC_MUNICIPAL_NAMES.has(name));
}

/**
 * Formata a localização editorial pública da obra de maneira limpa:
 * - Quando há bairro específico: `Bairro · Cidade / UF` (ou `Bairro · Cidade` sem UF)
 * - Quando o bairro é o fallback genérico `"Área Municipal"`: omite o prefixo e exibe
 *   apenas `Cidade / UF` (ou `Cidade` sem UF).
 */
export function formatArtworkLocation(params: {
  readonly neighborhoodName?: string | null;
  readonly neighborhoodSlug?: string | null;
  readonly cityName: string;
  readonly stateCode?: string | null;
  readonly includeState?: boolean;
}): string {
  const includeState = params.includeState ?? true;
  const cityPart =
    includeState && params.stateCode?.trim()
      ? `${params.cityName} / ${params.stateCode.trim()}`
      : params.cityName;

  const trimmedNeighborhood = params.neighborhoodName?.trim() ?? "";
  if (
    !trimmedNeighborhood ||
    isGenericMunicipalNeighborhood({
      name: trimmedNeighborhood,
      slug: params.neighborhoodSlug,
    })
  ) {
    return cityPart;
  }

  return `${trimmedNeighborhood} · ${cityPart}`;
}
