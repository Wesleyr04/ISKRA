import * as React from "react";
import { connection } from "next/server";
import {
  AdminV4Console,
  type AdminV4Tab,
} from "@/components/admin/AdminV4Console";
import { requireStaffRole } from "@/services/auth.service";
import { createProductionAdminV4Service } from "@/services/admin-v4.service";
import {
  getSaoPauloSeasonMonth,
  listRecentSeasonMonths,
} from "@/lib/dominio/season";
import type { AdminV4OverviewDTO } from "@/domain/types/admin-v4";

const VALID_TABS = new Set<AdminV4Tab>([
  "obras",
  "feed",
  "participantes",
  "territorios",
  "artes_qr",
  "metricas",
]);

function buildEmptyOverview(): AdminV4OverviewDTO {
  const month = getSaoPauloSeasonMonth();
  return {
    data_source: "memory",
    month,
    available_months: listRecentSeasonMonths(12),
    metrics: {
      month,
      artworks_by_status: { pending: 0, published: 0, hidden: 0, deleted: 0 },
      prints_available_count: 0,
      participants_active: 0,
      participants_restricted: 0,
      active_neighborhoods: 0,
      inactive_neighborhoods: 0,
      active_city_maps: 0,
      active_boundaries: 0,
      scans_total_events: 0,
      scans_counted_general: 0,
      scans_counted_territorial: 0,
      scans_non_localized_general: 0,
      scans_rejected_or_duplicate: 0,
      localization_rate_pct: 0,
    },
    artworks: [],
    participants: [],
    neighborhoods: [],
    city_maps: [],
    audit_logs: [],
  };
}

export default async function AdminDashboardPage({
  searchParams,
}: {
  searchParams: Promise<{ tab?: string; month?: string }>;
}) {
  await connection();
  const staff = await requireStaffRole(["admin", "editor"]);
  const sp = await searchParams;
  const tabParam = sp?.tab as AdminV4Tab | undefined;
  const initialTab: AdminV4Tab =
    tabParam && VALID_TABS.has(tabParam) ? tabParam : "obras";

  const service = createProductionAdminV4Service();
  const initialOverview = service
    ? await service.getOverview(sp?.month ?? null)
    : buildEmptyOverview();

  return (
    <AdminV4Console
      initialOverview={initialOverview}
      staff={staff}
      initialTab={initialTab}
    />
  );
}
