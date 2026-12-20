/**
 * Calcula a temporada mensal (`YYYY-MM`) exclusivamente no fuso `America/Sao_Paulo` (Seção 6.3).
 * Jamais confiar no horário enviado pelo navegador.
 */
export function getSaoPauloSeasonMonth(now: Date = new Date()): string {
  const parts = new Intl.DateTimeFormat("en-CA", {
    timeZone: "America/Sao_Paulo",
    year: "numeric",
    month: "2-digit",
  }).formatToParts(now);

  const year = parts.find((p) => p.type === "year")?.value ?? "2026";
  const month = parts.find((p) => p.type === "month")?.value ?? "01";
  return `${year}-${month}`;
}

export function listRecentSeasonMonths(count = 6, now: Date = new Date()): string[] {
  const current = getSaoPauloSeasonMonth(now);
  const [yStr, mStr] = current.split("-");
  let year = Number(yStr);
  let month = Number(mStr);
  const months: string[] = [];

  for (let i = 0; i < count; i++) {
    months.push(`${year}-${month < 10 ? "0" : ""}${month}`);
    month -= 1;
    if (month < 1) {
      month = 12;
      year -= 1;
    }
  }

  return months;
}

export function isValidSeasonMonth(value: string | null | undefined): value is string {
  if (!value) return false;
  return /^\d{4}-(0[1-9]|1[0-2])$/.test(value);
}

const MONTH_SHORT_PT = [
  "Jan",
  "Fev",
  "Mar",
  "Abr",
  "Mai",
  "Jun",
  "Jul",
  "Ago",
  "Set",
  "Out",
  "Nov",
  "Dez",
] as const;

const MONTH_LONG_PT = [
  "Janeiro",
  "Fevereiro",
  "Março",
  "Abril",
  "Maio",
  "Junho",
  "Julho",
  "Agosto",
  "Setembro",
  "Outubro",
  "Novembro",
  "Dezembro",
] as const;

/**
 * Converte `YYYY-MM` em formato legível (`Dez 2026` ou `Dezembro de 2026`),
 * preservando `YYYY-MM` exclusivamente para APIs e query strings.
 */
export function formatSeasonMonthLabel(
  seasonMonth: string,
  style: "short" | "long" = "short"
): string {
  if (!isValidSeasonMonth(seasonMonth)) return seasonMonth;
  const [yearStr, monthStr] = seasonMonth.split("-");
  const idx = Number(monthStr) - 1;
  if (idx < 0 || idx > 11) return seasonMonth;
  return style === "long"
    ? `${MONTH_LONG_PT[idx]} de ${yearStr}`
    : `${MONTH_SHORT_PT[idx]} ${yearStr}`;
}
