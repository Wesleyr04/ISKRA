"use client";

import * as React from "react";
import Link from "next/link";
import {
  Activity,
  Check,
  Copy,
  Download,
  Eye,
  EyeOff,
  Film,
  FolderOpen,
  KeyRound,
  Layers,
  MapPin,
  Printer,
  QrCode,
  RefreshCw,
  RotateCcw,
  ShieldAlert,
  ShieldCheck,
  Trash2,
  UploadCloud,
  Users,
} from "lucide-react";
import type { StaffUser } from "@/domain/types/auth";
import type {
  AdminArtworkRow,
  AdminParticipantRow,
  AdminV4OverviewDTO,
} from "@/domain/types/admin-v4";
import { BRAZILIAN_STATES } from "@/lib/circulation/brazil-states";
import { cn } from "@/lib/utils";
import { AdminAcervoTab } from "./AdminAcervoTab";
import { AdminFeedTab } from "./AdminFeedTab";
import { AdminQrTemplatesTab } from "./AdminQrTemplatesTab";

export type AdminV4Tab =
  | "obras"
  | "feed"
  | "acervo"
  | "participantes"
  | "territorios"
  | "artes_qr"
  | "metricas";

export interface AdminV4ConsoleProps {
  initialOverview: AdminV4OverviewDTO;
  staff: StaffUser;
  initialTab?: AdminV4Tab;
}

function formatPriceBRL(cents: number | null): string {
  if (cents === null) return "—";
  return new Intl.NumberFormat("pt-BR", {
    style: "currency",
    currency: "BRL",
  }).format(cents / 100);
}

function formatDateTime(iso: string): string {
  try {
    return new Intl.DateTimeFormat("pt-BR", {
      dateStyle: "short",
      timeStyle: "short",
    }).format(new Date(iso));
  } catch {
    return iso;
  }
}

const STATUS_BADGE: Record<
  AdminArtworkRow["status"],
  { label: string; className: string }
> = {
  pending: {
    label: "Pendente",
    className: "border-amber-400/30 bg-amber-400/10 text-amber-300",
  },
  published: {
    label: "Publicada",
    className: "border-emerald-400/30 bg-emerald-400/10 text-emerald-300",
  },
  hidden: {
    label: "Oculta",
    className: "border-white/20 bg-white/5 text-[#8E8E93]",
  },
  deleted: {
    label: "Excluída (lógica)",
    className: "border-red-400/30 bg-red-500/10 text-red-300",
  },
};

export function AdminV4Console({
  initialOverview,
  staff,
  initialTab = "obras",
}: AdminV4ConsoleProps) {
  const isAdmin = staff.role === "admin";
  const [overview, setOverview] =
    React.useState<AdminV4OverviewDTO>(initialOverview);
  const [activeTab, setActiveTab] = React.useState<AdminV4Tab>(initialTab);
  const [busyKey, setBusyKey] = React.useState<string | null>(null);
  const [feedback, setFeedback] = React.useState<{
    type: "ok" | "error";
    text: string;
  } | null>(null);

  // Filtros da aba Obras
  const [artworkQuery, setArtworkQuery] = React.useState("");
  const [artworkStatusFilter, setArtworkStatusFilter] = React.useState<
    "all" | AdminArtworkRow["status"]
  >("all");
  const [editingPrintId, setEditingPrintId] = React.useState<string | null>(
    null
  );
  const [expandedQrArtworkId, setExpandedQrArtworkId] = React.useState<
    string | null
  >(null);
  const [copiedQrArtworkId, setCopiedQrArtworkId] = React.useState<
    string | null
  >(null);
  const [printForm, setPrintForm] = React.useState<{
    available: boolean;
    priceReais: string;
    info: string;
    reason: string;
  }>({ available: false, priceReais: "", info: "", reason: "" });

  // Filtros e recuperação de PIN na aba Participantes
  const [participantQuery, setParticipantQuery] = React.useState("");
  const [pinResetTarget, setPinResetTarget] =
    React.useState<AdminParticipantRow | null>(null);
  const [pinForm, setPinForm] = React.useState({
    newPin: "",
    generateRandom: true,
    reason: "",
  });
  const [lastGeneratedPin, setLastGeneratedPin] = React.useState<{
    vulgo: string;
    pin: string;
  } | null>(null);
  const [copiedPin, setCopiedPin] = React.useState(false);

  // Filtros e formulários da aba Territórios
  const [territoryQuery, setTerritoryQuery] = React.useState("");
  const [nbForm, setNbForm] = React.useState({
    state_code: "SP",
    city_name: "",
    name: "",
    svg_region_id: "",
    reason: "",
  });
  const [cityMapForm, setCityMapForm] = React.useState({
    state_code: "SP",
    city_name: "",
    city_slug: "",
    svg_asset_path: "/maps/sp-",
    map_active: true,
    reason: "",
  });

  const refreshOverview = React.useCallback(
    async (monthOverride?: string) => {
      const targetMonth = monthOverride ?? overview.month;
      setBusyKey("refresh");
      try {
        const res = await fetch(
          `/api/admin/v4/overview?month=${encodeURIComponent(targetMonth)}`,
          { cache: "no-store" }
        );
        if (!res.ok) {
          const data = (await res.json().catch(() => ({}))) as {
            message?: string;
          };
          throw new Error(data.message ?? "Falha ao atualizar painel.");
        }
        const next = (await res.json()) as AdminV4OverviewDTO;
        setOverview(next);
      } catch (err) {
        setFeedback({
          type: "error",
          text:
            err instanceof Error ? err.message : "Erro ao recarregar dados.",
        });
      } finally {
        setBusyKey(null);
      }
    },
    [overview.month]
  );

  // --- Ações da Aba Obras ---
  const handleArtworkStatus = async (
    artwork: AdminArtworkRow,
    status: "published" | "hidden" | "deleted"
  ) => {
    if (status === "deleted") {
      const confirmed = window.confirm(
        `Confirmar exclusão lógica da obra "${artwork.title}"? O registro histórico de QR/scans será preservado.`
      );
      if (!confirmed) return;
    }

    setBusyKey(`status:${artwork.id}`);
    setFeedback(null);
    try {
      const res = await fetch(`/api/admin/v4/artworks/${artwork.id}/status`, {
        method: "PATCH",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ status }),
      });
      const data = (await res.json().catch(() => ({}))) as {
        message?: string;
        mediaPromoted?: boolean;
      };
      if (!res.ok) {
        throw new Error(data.message ?? "Falha ao atualizar status da obra.");
      }
      setFeedback({
        type: "ok",
        text: data.mediaPromoted
          ? `Obra "${artwork.title}" atualizada para ${status} e mídia promovida para pública.`
          : `Obra "${artwork.title}" atualizada para ${status}.`,
      });
      await refreshOverview();
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro na operação.",
      });
    } finally {
      setBusyKey(null);
    }
  };

  const handlePromoteMedia = async (artwork: AdminArtworkRow) => {
    setBusyKey(`promote:${artwork.id}`);
    setFeedback(null);
    try {
      const res = await fetch(`/api/admin/artworks/${artwork.id}/promote`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          reason: "Promoção manual via painel administrativo v4.4",
        }),
      });
      const data = (await res.json().catch(() => ({}))) as {
        message?: string;
        alreadyPublic?: boolean;
      };
      if (!res.ok) {
        throw new Error(data.message ?? "Falha na promoção de mídia.");
      }
      setFeedback({
        type: "ok",
        text: data.alreadyPublic
          ? `Mídia de "${artwork.title}" já estava no bucket público.`
          : `Mídia de "${artwork.title}" promovida com sucesso para iskra-media-public.`,
      });
      await refreshOverview();
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao promover mídia.",
      });
    } finally {
      setBusyKey(null);
    }
  };

  const openPrintEditor = (artwork: AdminArtworkRow) => {
    setEditingPrintId(artwork.id);
    setPrintForm({
      available: artwork.print_available,
      priceReais:
        artwork.print_price_cents !== null
          ? (artwork.print_price_cents / 100).toFixed(2)
          : "",
      info: artwork.print_info ?? "",
      reason: "",
    });
  };

  const handleSavePrint = async (artwork: AdminArtworkRow) => {
    const parsedReais = printForm.priceReais.trim()
      ? Number(printForm.priceReais.replace(",", "."))
      : null;
    if (
      printForm.available &&
      (parsedReais === null || Number.isNaN(parsedReais) || parsedReais < 0)
    ) {
      setFeedback({
        type: "error",
        text: "Informe um preço válido em reais para disponibilizar o print.",
      });
      return;
    }

    setBusyKey(`print:${artwork.id}`);
    setFeedback(null);
    try {
      const res = await fetch(`/api/admin/v4/artworks/${artwork.id}/print`, {
        method: "PATCH",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          print_available: printForm.available,
          print_price_cents:
            parsedReais !== null && !Number.isNaN(parsedReais)
              ? Math.round(parsedReais * 100)
              : null,
          print_info: printForm.info.trim() || null,
          reason: printForm.reason.trim() || undefined,
        }),
      });
      const data = (await res.json().catch(() => ({}))) as { message?: string };
      if (!res.ok) {
        throw new Error(data.message ?? "Falha ao atualizar print.");
      }
      setEditingPrintId(null);
      setFeedback({
        type: "ok",
        text: `Configuração de print salva para "${artwork.title}".`,
      });
      await refreshOverview();
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao salvar print.",
      });
    } finally {
      setBusyKey(null);
    }
  };

  // --- Ações da Aba Participantes ---
  const handleParticipantStatus = async (
    participant: AdminParticipantRow,
    nextStatus: "active" | "restricted"
  ) => {
    const reason = window.prompt(
      `Justificativa obrigatória para ${
        nextStatus === "restricted" ? "restringir" : "reativar"
      } o vulgo "${participant.vulgo}":`
    );
    if (!reason || reason.trim().length < 3) return;

    setBusyKey(`pstatus:${participant.id}`);
    setFeedback(null);
    try {
      const res = await fetch(
        `/api/admin/v4/participants/${participant.id}/status`,
        {
          method: "PATCH",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ status: nextStatus, reason: reason.trim() }),
        }
      );
      const data = (await res.json().catch(() => ({}))) as { message?: string };
      if (!res.ok) {
        throw new Error(
          data.message ?? "Falha ao atualizar status do participante."
        );
      }
      setFeedback({
        type: "ok",
        text: `Participante "${participant.vulgo}" atualizado para ${nextStatus}.`,
      });
      await refreshOverview();
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro na operação.",
      });
    } finally {
      setBusyKey(null);
    }
  };

  const handleResetPinSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!pinResetTarget) return;

    setBusyKey(`pin:${pinResetTarget.id}`);
    setFeedback(null);
    setLastGeneratedPin(null);
    try {
      const res = await fetch(
        `/api/admin/v4/participants/${pinResetTarget.id}/reset-pin`,
        {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({
            generate_random: pinForm.generateRandom,
            new_pin: pinForm.generateRandom ? undefined : pinForm.newPin,
            reason: pinForm.reason,
          }),
        }
      );
      const data = (await res.json().catch(() => ({}))) as {
        message?: string;
        generated_pin?: string | null;
        vulgo?: string;
      };
      if (!res.ok) {
        throw new Error(data.message ?? "Falha ao redefinir PIN.");
      }

      if (data.generated_pin) {
        setLastGeneratedPin({
          vulgo: data.vulgo ?? pinResetTarget.vulgo,
          pin: data.generated_pin,
        });
      }
      setPinResetTarget(null);
      setPinForm({ newPin: "", generateRandom: true, reason: "" });
      setFeedback({
        type: "ok",
        text: `PIN de "${pinResetTarget.vulgo}" redefinido e bloqueio limpo com auditoria segura (sem gravar segredos).`,
      });
      await refreshOverview();
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao redefinir PIN.",
      });
    } finally {
      setBusyKey(null);
    }
  };

  // --- Ações da Aba Territórios ---
  const handleCreateNeighborhood = async (e: React.FormEvent) => {
    e.preventDefault();
    setBusyKey("create-nb");
    setFeedback(null);
    try {
      const res = await fetch("/api/admin/v4/territories/neighborhoods", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          state_code: nbForm.state_code,
          city_name: nbForm.city_name,
          name: nbForm.name,
          svg_region_id: nbForm.svg_region_id.trim() || null,
          reason: nbForm.reason.trim() || undefined,
        }),
      });
      const data = (await res.json().catch(() => ({}))) as { message?: string };
      if (!res.ok) {
        throw new Error(data.message ?? "Falha ao cadastrar bairro.");
      }
      setNbForm((prev) => ({
        ...prev,
        name: "",
        svg_region_id: "",
        reason: "",
      }));
      setFeedback({
        type: "ok",
        text: `Bairro "${nbForm.name}" cadastrado em ${nbForm.city_name}/${nbForm.state_code}.`,
      });
      await refreshOverview();
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao cadastrar bairro.",
      });
    } finally {
      setBusyKey(null);
    }
  };

  const handleToggleNeighborhood = async (id: string, nextActive: boolean) => {
    setBusyKey(`nb:${id}`);
    setFeedback(null);
    try {
      const res = await fetch(`/api/admin/v4/territories/neighborhoods/${id}`, {
        method: "PATCH",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ active: nextActive }),
      });
      const data = (await res.json().catch(() => ({}))) as { message?: string };
      if (!res.ok) {
        throw new Error(data.message ?? "Falha ao alterar status do bairro.");
      }
      setFeedback({
        type: "ok",
        text: nextActive
          ? "Bairro reativado com sucesso."
          : "Bairro desativado (histórico preservado).",
      });
      await refreshOverview();
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao atualizar bairro.",
      });
    } finally {
      setBusyKey(null);
    }
  };

  const handleUpsertCityMap = async (
    payload: {
      state_code: string;
      city_name: string;
      city_slug: string;
      svg_asset_path: string;
      map_active: boolean;
      reason?: string;
    },
    key: string
  ) => {
    setBusyKey(key);
    setFeedback(null);
    try {
      const res = await fetch("/api/admin/v4/territories/city-maps", {
        method: "PUT",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(payload),
      });
      const data = (await res.json().catch(() => ({}))) as { message?: string };
      if (!res.ok) {
        throw new Error(data.message ?? "Falha ao atualizar city_maps.");
      }
      setFeedback({
        type: "ok",
        text: `Mapa municipal ${payload.city_name}/${payload.state_code} ${
          payload.map_active ? "ativado" : "desativado"
        }.`,
      });
      await refreshOverview();
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao atualizar mapa.",
      });
    } finally {
      setBusyKey(null);
    }
  };

  // Listas filtradas
  const filteredArtworks = React.useMemo(() => {
    const q = artworkQuery.trim().toLowerCase();
    return overview.artworks.filter((a) => {
      if (artworkStatusFilter !== "all" && a.status !== artworkStatusFilter) {
        return false;
      }
      if (!q) return true;
      return (
        a.title.toLowerCase().includes(q) ||
        a.participant.vulgo.toLowerCase().includes(q) ||
        a.slug.toLowerCase().includes(q) ||
        a.neighborhood.city_name.toLowerCase().includes(q) ||
        a.neighborhood.name.toLowerCase().includes(q)
      );
    });
  }, [artworkQuery, artworkStatusFilter, overview.artworks]);

  const filteredParticipants = React.useMemo(() => {
    const q = participantQuery.trim().toLowerCase();
    if (!q) return overview.participants;
    return overview.participants.filter(
      (p) =>
        p.vulgo.toLowerCase().includes(q) ||
        p.vulgo_slug.toLowerCase().includes(q)
    );
  }, [overview.participants, participantQuery]);

  const filteredNeighborhoods = React.useMemo(() => {
    const q = territoryQuery.trim().toLowerCase();
    if (!q) return overview.neighborhoods;
    return overview.neighborhoods.filter(
      (n) =>
        n.name.toLowerCase().includes(q) ||
        n.city_name.toLowerCase().includes(q) ||
        n.state_code.toLowerCase().includes(q)
    );
  }, [overview.neighborhoods, territoryQuery]);

  const tabs: {
    id: AdminV4Tab;
    label: string;
    count?: number;
    icon: React.ComponentType<{ className?: string }>;
    adminOnly?: boolean;
  }[] = [
    {
      id: "obras",
      label: "Obras",
      count: overview.artworks.length,
      icon: Layers,
    },
    {
      id: "feed",
      label: "Feed",
      icon: Film,
      adminOnly: true,
    },
    {
      id: "acervo",
      label: "Acervo",
      icon: FolderOpen,
      adminOnly: true,
    },
    {
      id: "participantes",
      label: "Participantes",
      count: overview.participants.length,
      icon: Users,
      adminOnly: true,
    },
    {
      id: "territorios",
      label: "Territórios",
      count: overview.neighborhoods.length,
      icon: MapPin,
      adminOnly: true,
    },
    {
      id: "artes_qr",
      label: "Artes QR",
      icon: QrCode,
      adminOnly: true,
    },
    {
      id: "metricas",
      label: "Métricas & Logs",
      count: overview.audit_logs.length,
      icon: Activity,
    },
  ];

  const visibleTabs = tabs.filter((t) => !t.adminOnly || isAdmin);

  const handleCopyQrLink = async (artwork: AdminArtworkRow) => {
    const qrPath = `/q/${artwork.qr_code}`;
    const fullUrl =
      typeof window !== "undefined" && window.location?.origin
        ? `${window.location.origin}${qrPath}`
        : qrPath;
    try {
      await navigator.clipboard.writeText(fullUrl);
      setCopiedQrArtworkId(artwork.id);
      setTimeout(() => {
        setCopiedQrArtworkId((curr) => (curr === artwork.id ? null : curr));
      }, 2200);
    } catch {
      setFeedback({
        type: "error",
        text: `Não foi possível copiar automaticamente. Link QR: ${fullUrl}`,
      });
    }
  };

  return (
    <div className="space-y-8 text-[#F5F5F7]">
      {/* Cabeçalho Administrativo */}
      <header className="flex flex-col gap-4 border-b border-white/[0.08] pb-6 sm:flex-row sm:items-end sm:justify-between">
        <div>
          <p className="font-mono text-[11px] tracking-[0.18em] text-[#D0BD65] uppercase">
            RUÍDO v4.7 · Administração Auditada ({staff.role})
          </p>
          <h1 className="mt-1 font-serif text-3xl tracking-tight text-[#F5F5F7] sm:text-4xl">
            Central de Circulação &amp; Territórios
          </h1>
        </div>

        <div className="flex flex-wrap items-center gap-2.5">
          <span className="rounded-full border border-white/15 bg-[#111113] px-3 py-1 font-mono text-[11px] text-[#8E8E93]">
            Temporada: <strong className="text-[#F5F5F7]">{overview.month}</strong>
          </span>
          <button
            type="button"
            onClick={() => void refreshOverview()}
            disabled={busyKey === "refresh"}
            className="inline-flex items-center gap-1.5 rounded-lg border border-white/15 bg-[#111113] px-3 py-1.5 font-mono text-xs text-[#F5F5F7] transition-colors hover:border-white/40 disabled:opacity-50 cursor-pointer"
          >
            <RefreshCw
              className={cn(
                "size-3.5",
                busyKey === "refresh" && "animate-spin"
              )}
              aria-hidden="true"
            />
            <span>Atualizar</span>
          </button>
        </div>
      </header>

      {/* Banner de feedback operacional */}
      {feedback ? (
        <div
          role={feedback.type === "error" ? "alert" : "status"}
          className={cn(
            "rounded-xl border px-4 py-3 text-xs font-mono",
            feedback.type === "error"
              ? "border-red-400/35 bg-red-500/10 text-red-200"
              : "border-emerald-400/35 bg-emerald-500/10 text-emerald-200"
          )}
        >
          {feedback.text}
        </div>
      ) : null}

      {/* Exibição única de PIN gerado automaticamente */}
      {lastGeneratedPin ? (
        <div
          role="status"
          className="rounded-xl border border-[#D0BD65]/45 bg-[#16150E] p-4 space-y-2"
        >
          <div className="flex flex-wrap items-center justify-between gap-2">
            <p className="font-mono text-xs uppercase tracking-[0.12em] text-[#D0BD65]">
              Novo PIN gerado para {lastGeneratedPin.vulgo} (exibição única — não gravado em logs)
            </p>
            <button
              type="button"
              onClick={() => {
                void navigator.clipboard?.writeText(lastGeneratedPin.pin);
                setCopiedPin(true);
                window.setTimeout(() => setCopiedPin(false), 2000);
              }}
              className="inline-flex items-center gap-1.5 rounded-lg border border-[#D0BD65]/40 px-2.5 py-1 font-mono text-[11px] text-[#D0BD65] hover:bg-[#D0BD65]/10 cursor-pointer"
            >
              {copiedPin ? (
                <>
                  <Check className="size-3" /> Copiado
                </>
              ) : (
                <>
                  <Copy className="size-3" /> Copiar PIN
                </>
              )}
            </button>
          </div>
          <p className="font-mono text-2xl tracking-[0.22em] text-white">
            {lastGeneratedPin.pin}
          </p>
        </div>
      ) : null}

      {/* Abas oficiais da Seção 11.3 */}
      <div
        role="tablist"
        aria-label="Abas administrativas RUÍDO"
        className="flex flex-wrap gap-2 border-b border-white/[0.08] pb-3"
      >
        {visibleTabs.map((tab) => {
          const Icon = tab.icon;
          const active = activeTab === tab.id;
          return (
            <button
              key={tab.id}
              type="button"
              role="tab"
              aria-selected={active}
              onClick={() => setActiveTab(tab.id)}
              className={cn(
                "inline-flex items-center gap-2 rounded-lg px-4 py-2 font-mono text-xs uppercase tracking-[0.1em] transition-colors cursor-pointer",
                active
                  ? "bg-white text-[#09090B] font-medium"
                  : "border border-white/10 bg-[#111113] text-[#8E8E93] hover:border-white/30 hover:text-[#F5F5F7]"
              )}
            >
              <Icon className="size-3.5" aria-hidden="true" />
              <span>{tab.label}</span>
              {typeof tab.count === "number" ? (
                <span
                  className={cn(
                    "rounded-full px-1.5 py-0.5 text-[10px]",
                    active
                      ? "bg-[#09090B]/15 text-[#09090B]"
                      : "bg-white/10 text-[#F5F5F7]"
                  )}
                >
                  {tab.count}
                </span>
              ) : null}
            </button>
          );
        })}
      </div>

      {/* ===================================================================== */}
      {/* ABA 1: OBRAS & PRINTS                                                  */}
      {/* ===================================================================== */}
      {activeTab === "obras" ? (
        <section aria-label="Gestão de obras" className="space-y-5">
          <div className="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
            <input
              type="search"
              value={artworkQuery}
              onChange={(e) => setArtworkQuery(e.target.value)}
              placeholder="Buscar por título, vulgo, slug ou bairro..."
              aria-label="Buscar obras"
              className="w-full rounded-lg border border-white/15 bg-[#111113] px-3.5 py-2 text-sm text-[#F5F5F7] placeholder:text-[#8E8E93] focus:border-white focus:outline-none sm:max-w-md"
            />

            <div className="flex flex-wrap gap-1.5">
              {(["all", "pending", "published", "hidden", "deleted"] as const).map(
                (st) => (
                  <button
                    key={st}
                    type="button"
                    onClick={() => setArtworkStatusFilter(st)}
                    className={cn(
                      "rounded-lg px-2.5 py-1.5 font-mono text-[11px] uppercase transition-colors cursor-pointer",
                      artworkStatusFilter === st
                        ? "bg-white text-[#09090B] font-medium"
                        : "border border-white/10 bg-[#111113] text-[#8E8E93] hover:text-[#F5F5F7]"
                    )}
                  >
                    {st === "all" ? "Todas" : STATUS_BADGE[st].label}
                  </button>
                )
              )}
            </div>
          </div>

          {filteredArtworks.length === 0 ? (
            <div className="rounded-xl border border-white/[0.08] bg-[#111113] p-8 text-center text-sm text-[#8E8E93]">
              Nenhuma obra encontrada para o filtro atual.
            </div>
          ) : (
            <div className="space-y-4">
              {filteredArtworks.map((artwork) => {
                const badge = STATUS_BADGE[artwork.status];
                const isEditingPrint = editingPrintId === artwork.id;
                const isQrExpanded = expandedQrArtworkId === artwork.id;
                const isQrCopied = copiedQrArtworkId === artwork.id;

                return (
                  <article
                    key={artwork.id}
                    className="rounded-xl border border-white/[0.08] bg-[#111113] p-4 sm:p-5 space-y-4"
                  >
                    <div className="flex flex-col gap-4 lg:flex-row lg:items-start lg:justify-between">
                      <div className="flex gap-4">
                        <div className="size-20 shrink-0 overflow-hidden rounded-lg border border-white/10 bg-black flex items-center justify-center">
                          {artwork.images[0]?.preview_url ? (
                            // eslint-disable-next-line @next/next/no-img-element
                            <img
                              src={artwork.images[0].preview_url}
                              alt={artwork.title}
                              className="size-full object-cover"
                            />
                          ) : (
                            <span className="px-2 text-center font-mono text-[10px] text-[#8E8E93] uppercase">
                              Mídia privada
                            </span>
                          )}
                        </div>

                        <div className="min-w-0 space-y-1.5">
                          <div className="flex flex-wrap items-center gap-2">
                            <span
                              className={cn(
                                "rounded-full border px-2 py-0.5 font-mono text-[10px] uppercase",
                                badge.className
                              )}
                            >
                              {badge.label}
                            </span>
                            {artwork.has_private_media ? (
                              <span className="rounded-full border border-amber-400/35 bg-amber-500/10 px-2 py-0.5 font-mono text-[10px] text-amber-300 uppercase">
                                Bucket privado
                              </span>
                            ) : null}
                            {artwork.print_available ? (
                              <span className="rounded-full border border-[#D0BD65]/40 bg-[#D0BD65]/10 px-2 py-0.5 font-mono text-[10px] text-[#D0BD65] uppercase">
                                Print · {formatPriceBRL(artwork.print_price_cents)}
                              </span>
                            ) : null}
                          </div>

                          <h2 className="font-serif text-xl text-[#F5F5F7]">
                            {artwork.title}
                          </h2>

                          <p className="font-mono text-xs text-[#8E8E93]">
                            Vulgo:{" "}
                            <span className="text-[#F5F5F7]">
                              {artwork.participant.vulgo}
                            </span>{" "}
                            · Origem: {artwork.neighborhood.name},{" "}
                            {artwork.neighborhood.city_name}/
                            {artwork.neighborhood.state_code} · QR:{" "}
                            <Link
                              href={`/q/${artwork.qr_code}`}
                              className="text-[#D0BD65] hover:underline"
                            >
                              {artwork.qr_code}
                            </Link>
                          </p>

                          {artwork.contact_value ? (
                            <p className="font-mono text-[11px] text-[#8E8E93]">
                              Contato privado:{" "}
                              <span className="text-[#F5F5F7]">
                                {artwork.contact_value}
                              </span>
                            </p>
                          ) : null}
                        </div>
                      </div>

                      {/* Ações editoriais e comerciais */}
                      <div className="flex flex-wrap gap-2">
                        {artwork.status !== "published" ? (
                          <button
                            type="button"
                            disabled={busyKey === `status:${artwork.id}`}
                            onClick={() =>
                              void handleArtworkStatus(artwork, "published")
                            }
                            className="inline-flex items-center gap-1.5 rounded-lg bg-emerald-500/20 border border-emerald-400/35 px-3 py-1.5 font-mono text-[11px] text-emerald-200 uppercase hover:bg-emerald-500/30 cursor-pointer"
                          >
                            {artwork.status === "pending" ? (
                              <>
                                <Eye className="size-3.5" /> Aprovar
                              </>
                            ) : (
                              <>
                                <RotateCcw className="size-3.5" /> Restaurar
                              </>
                            )}
                          </button>
                        ) : (
                          <button
                            type="button"
                            disabled={busyKey === `status:${artwork.id}`}
                            onClick={() =>
                              void handleArtworkStatus(artwork, "hidden")
                            }
                            className="inline-flex items-center gap-1.5 rounded-lg border border-white/15 bg-black/40 px-3 py-1.5 font-mono text-[11px] text-[#F5F5F7] uppercase hover:border-white/40 cursor-pointer"
                          >
                            <EyeOff className="size-3.5" /> Ocultar
                          </button>
                        )}

                        {artwork.has_private_media ? (
                          <button
                            type="button"
                            disabled={busyKey === `promote:${artwork.id}`}
                            onClick={() => void handlePromoteMedia(artwork)}
                            className="inline-flex items-center gap-1.5 rounded-lg border border-amber-400/35 bg-amber-500/10 px-3 py-1.5 font-mono text-[11px] text-amber-200 uppercase hover:bg-amber-500/20 cursor-pointer"
                          >
                            <UploadCloud className="size-3.5" /> Promover mídia
                          </button>
                        ) : null}

                        {artwork.status !== "deleted" ? (
                          <>
                            <button
                              type="button"
                              onClick={() => void handleCopyQrLink(artwork)}
                              className="inline-flex items-center gap-1.5 rounded-lg border border-[#6FA3B8]/35 bg-[#6FA3B8]/10 px-3 py-1.5 font-mono text-[11px] text-[#94C5D8] uppercase hover:bg-[#6FA3B8]/20 cursor-pointer"
                            >
                              {isQrCopied ? (
                                <>
                                  <Check className="size-3.5" /> Link copiado
                                </>
                              ) : (
                                <>
                                  <Copy className="size-3.5" /> Copiar link QR
                                </>
                              )}
                            </button>

                            <button
                              type="button"
                              onClick={() =>
                                setExpandedQrArtworkId((curr) =>
                                  curr === artwork.id ? null : artwork.id
                                )
                              }
                              className="inline-flex items-center gap-1.5 rounded-lg border border-white/15 bg-black/40 px-3 py-1.5 font-mono text-[11px] text-[#F5F5F7] uppercase hover:border-white/40 cursor-pointer"
                            >
                              <QrCode className="size-3.5" /> QR Rua
                            </button>
                          </>
                        ) : null}

                        {isAdmin ? (
                          <button
                            type="button"
                            onClick={() =>
                              isEditingPrint
                                ? setEditingPrintId(null)
                                : openPrintEditor(artwork)
                            }
                            className="inline-flex items-center gap-1.5 rounded-lg border border-[#D0BD65]/35 bg-[#D0BD65]/10 px-3 py-1.5 font-mono text-[11px] text-[#D0BD65] uppercase hover:bg-[#D0BD65]/20 cursor-pointer"
                          >
                            <Printer className="size-3.5" /> Print
                          </button>
                        ) : null}

                        {isAdmin && artwork.status !== "deleted" ? (
                          <button
                            type="button"
                            disabled={busyKey === `status:${artwork.id}`}
                            onClick={() =>
                              void handleArtworkStatus(artwork, "deleted")
                            }
                            className="inline-flex items-center gap-1.5 rounded-lg border border-red-400/35 bg-red-500/10 px-3 py-1.5 font-mono text-[11px] text-red-200 uppercase hover:bg-red-500/20 cursor-pointer"
                          >
                            <Trash2 className="size-3.5" /> Excluir
                          </button>
                        ) : null}
                      </div>
                    </div>

                    {/* Operação Física: QR Code rastreável de rua (/q/[qr_code]) */}
                    {isQrExpanded && artwork.status !== "deleted" ? (
                      <div
                        data-testid={`admin-qr-panel-${artwork.id}`}
                        className="flex flex-col gap-4 rounded-lg border border-[#6FA3B8]/30 bg-black/50 p-4 sm:flex-row sm:items-center sm:justify-between"
                      >
                        <div className="flex items-center gap-4">
                          <div className="size-24 shrink-0 overflow-hidden rounded-md border border-white/15 bg-white p-1.5">
                            {/* eslint-disable-next-line @next/next/no-img-element */}
                            <img
                              src={`/api/artworks/${encodeURIComponent(artwork.id)}/qr?format=svg`}
                              alt={`QR Code de ${artwork.title}`}
                              className="size-full object-contain"
                            />
                          </div>
                          <div className="space-y-1">
                            <p className="font-mono text-[10px] tracking-[0.14em] text-[#94C5D8] uppercase">
                              QR Code de Rua · Rastreamento DOMÍNIO
                            </p>
                            <p className="font-mono text-xs text-[#F5F5F7]">
                              /q/{artwork.qr_code}
                            </p>
                            <p className="text-[11px] text-[#8E8E93]">
                              Use este QR em lambes, adesivos ou materiais impressos para registrar leituras reais na rua.
                            </p>
                          </div>
                        </div>

                        <div className="flex flex-wrap gap-2">
                          <a
                            href={`/api/artworks/${encodeURIComponent(artwork.id)}/qr?format=png`}
                            download={`ruido-qr-${artwork.slug}.png`}
                            className="inline-flex items-center gap-1.5 rounded-lg border border-white/20 bg-white px-3 py-1.5 font-mono text-[11px] font-medium text-[#09090B] uppercase hover:opacity-90"
                          >
                            <Download className="size-3.5" /> Baixar PNG
                          </a>
                          <a
                            href={`/api/artworks/${encodeURIComponent(artwork.id)}/qr?format=svg`}
                            download={`ruido-qr-${artwork.slug}.svg`}
                            className="inline-flex items-center gap-1.5 rounded-lg border border-white/20 bg-[#16161A] px-3 py-1.5 font-mono text-[11px] text-[#F5F5F7] uppercase hover:border-white/45"
                          >
                            <Download className="size-3.5" /> Baixar SVG
                          </a>
                        </div>
                      </div>
                    ) : null}

                    {/* Editor inline de Print (Seção 10 — sem checkout/Paguezy) */}
                    {isEditingPrint && isAdmin ? (
                      <div className="rounded-lg border border-[#D0BD65]/25 bg-black/50 p-4 space-y-3">
                        <p className="font-mono text-[11px] tracking-[0.12em] text-[#D0BD65] uppercase">
                          Gestão de Print · {artwork.title}
                        </p>
                        <div className="grid gap-3 sm:grid-cols-3">
                          <label className="flex items-center gap-2 text-xs text-[#F5F5F7]">
                            <input
                              type="checkbox"
                              checked={printForm.available}
                              onChange={(e) =>
                                setPrintForm((p) => ({
                                  ...p,
                                  available: e.target.checked,
                                }))
                              }
                            />
                            Disponível na página /prints
                          </label>

                          <label className="space-y-1 text-xs">
                            <span className="block font-mono text-[10px] text-[#8E8E93] uppercase">
                              Preço (R$)
                            </span>
                            <input
                              type="text"
                              value={printForm.priceReais}
                              onChange={(e) =>
                                setPrintForm((p) => ({
                                  ...p,
                                  priceReais: e.target.value,
                                }))
                              }
                              placeholder="240.00"
                              className="w-full rounded-lg border border-white/15 bg-[#111113] px-3 py-1.5 font-mono text-xs text-[#F5F5F7]"
                            />
                          </label>

                          <label className="space-y-1 text-xs">
                            <span className="block font-mono text-[10px] text-[#8E8E93] uppercase">
                              Justificativa (opcional)
                            </span>
                            <input
                              type="text"
                              value={printForm.reason}
                              onChange={(e) =>
                                setPrintForm((p) => ({
                                  ...p,
                                  reason: e.target.value,
                                }))
                              }
                              placeholder="Tiragem autorizada"
                              className="w-full rounded-lg border border-white/15 bg-[#111113] px-3 py-1.5 text-xs text-[#F5F5F7]"
                            />
                          </label>
                        </div>

                        <label className="block space-y-1 text-xs">
                          <span className="block font-mono text-[10px] text-[#8E8E93] uppercase">
                            Informações técnicas do print (papel, dimensão, tiragem, contato)
                          </span>
                          <textarea
                            rows={2}
                            value={printForm.info}
                            onChange={(e) =>
                              setPrintForm((p) => ({
                                ...p,
                                info: e.target.value,
                              }))
                            }
                            className="w-full rounded-lg border border-white/15 bg-[#111113] px-3 py-1.5 text-xs text-[#F5F5F7]"
                          />
                        </label>

                        <div className="flex gap-2">
                          <button
                            type="button"
                            disabled={busyKey === `print:${artwork.id}`}
                            onClick={() => void handleSavePrint(artwork)}
                            className="rounded-lg bg-[#D0BD65] px-4 py-1.5 font-mono text-xs font-medium text-[#09090B] uppercase cursor-pointer"
                          >
                            Salvar print
                          </button>
                          <button
                            type="button"
                            onClick={() => setEditingPrintId(null)}
                            className="rounded-lg border border-white/15 px-3 py-1.5 font-mono text-xs text-[#8E8E93] uppercase cursor-pointer"
                          >
                            Cancelar
                          </button>
                        </div>
                      </div>
                    ) : null}
                  </article>
                );
              })}
            </div>
          )}
        </section>
      ) : null}

      {/* ===================================================================== */}
      {/* ABA 2: PARTICIPANTES & RECUPERAÇÃO DE PIN                              */}
      {/* ===================================================================== */}
      {activeTab === "participantes" && isAdmin ? (
        <section aria-label="Gestão de participantes" className="space-y-5">
          <input
            type="search"
            value={participantQuery}
            onChange={(e) => setParticipantQuery(e.target.value)}
            placeholder="Buscar vulgo ou slug..."
            aria-label="Buscar participantes"
            className="w-full rounded-lg border border-white/15 bg-[#111113] px-3.5 py-2 text-sm text-[#F5F5F7] placeholder:text-[#8E8E93] focus:border-white focus:outline-none sm:max-w-md"
          />

          {/* Modal / Painel de Recuperação de PIN */}
          {pinResetTarget ? (
            <form
              onSubmit={(e) => void handleResetPinSubmit(e)}
              className="rounded-xl border border-[#D0BD65]/40 bg-[#14130E] p-5 space-y-4"
            >
              <div className="flex items-center justify-between">
                <h2 className="font-serif text-2xl text-[#F5F5F7]">
                  Recuperação de PIN · {pinResetTarget.vulgo}
                </h2>
                <button
                  type="button"
                  onClick={() => setPinResetTarget(null)}
                  className="font-mono text-xs text-[#8E8E93] hover:text-white cursor-pointer"
                >
                  Fechar
                </button>
              </div>

              <div className="rounded-lg border border-white/10 bg-black/40 p-3 space-y-1.5">
                <p className="font-mono text-[10px] tracking-[0.14em] text-[#D0BD65] uppercase">
                  Contatos privados registrados em obras deste vulgo (para verificação humana)
                </p>
                {pinResetTarget.recovery_contacts.length === 0 ? (
                  <p className="text-xs text-[#8E8E93]">
                    Nenhum contato privado informado nas obras deste participante.
                  </p>
                ) : (
                  <ul className="space-y-1 text-xs font-mono">
                    {pinResetTarget.recovery_contacts.map((c) => (
                      <li key={c.artwork_id} className="text-[#F5F5F7]">
                        {c.contact_value}{" "}
                        <span className="text-[#8E8E93]">
                          (obra: {c.artwork_title})
                        </span>
                      </li>
                    ))}
                  </ul>
                )}
              </div>

              <div className="grid gap-3 sm:grid-cols-2">
                <label className="flex items-center gap-2 text-xs text-[#F5F5F7]">
                  <input
                    type="checkbox"
                    checked={pinForm.generateRandom}
                    onChange={(e) =>
                      setPinForm((p) => ({
                        ...p,
                        generateRandom: e.target.checked,
                      }))
                    }
                  />
                  Gerar PIN forte aleatório no servidor (recomendado)
                </label>

                {!pinForm.generateRandom ? (
                  <input
                    type="password"
                    value={pinForm.newPin}
                    onChange={(e) =>
                      setPinForm((p) => ({ ...p, newPin: e.target.value }))
                    }
                    placeholder="Novo PIN (4 a 12 caracteres)"
                    aria-label="Novo PIN manual"
                    required
                    className="rounded-lg border border-white/15 bg-[#111113] px-3 py-2 font-mono text-xs text-[#F5F5F7]"
                  />
                ) : null}
              </div>

              <input
                type="text"
                required
                minLength={5}
                value={pinForm.reason}
                onChange={(e) =>
                  setPinForm((p) => ({ ...p, reason: e.target.value }))
                }
                placeholder="Justificativa obrigatória (ex: identidade confirmada via contato cadastrado)"
                aria-label="Justificativa da redefinição de PIN"
                className="w-full rounded-lg border border-white/15 bg-[#111113] px-3 py-2 text-xs text-[#F5F5F7]"
              />

              <button
                type="submit"
                disabled={busyKey === `pin:${pinResetTarget.id}`}
                className="rounded-lg bg-[#D0BD65] px-4 py-2 font-mono text-xs font-medium text-[#09090B] uppercase cursor-pointer"
              >
                Confirmar redefinição de PIN
              </button>
            </form>
          ) : null}

          <div className="space-y-3">
            {filteredParticipants.map((p) => {
              const isLocked = p.locked_until !== null;
              return (
                <div
                  key={p.id}
                  className="flex flex-col gap-3 rounded-xl border border-white/[0.08] bg-[#111113] p-4 sm:flex-row sm:items-center sm:justify-between"
                >
                  <div className="space-y-1">
                    <div className="flex flex-wrap items-center gap-2">
                      <span
                        aria-hidden="true"
                        className="size-2.5 rounded-full"
                        style={{ backgroundColor: p.accent_color }}
                      />
                      <span className="font-serif text-xl text-[#F5F5F7]">
                        {p.vulgo}
                      </span>
                      <span className="font-mono text-xs text-[#8E8E93]">
                        @{p.vulgo_slug}
                      </span>
                      <span
                        className={cn(
                          "rounded-full border px-2 py-0.5 font-mono text-[10px] uppercase",
                          p.status === "active"
                            ? "border-emerald-400/30 bg-emerald-500/10 text-emerald-300"
                            : "border-red-400/30 bg-red-500/10 text-red-300"
                        )}
                      >
                        {p.status}
                      </span>
                      {isLocked && p.locked_until ? (
                        <span className="rounded-full border border-amber-400/35 bg-amber-500/10 px-2 py-0.5 font-mono text-[10px] text-amber-300 uppercase">
                          PIN bloqueado até {formatDateTime(p.locked_until)} ({p.failed_attempts} falhas)
                        </span>
                      ) : null}
                    </div>
                    <p className="font-mono text-xs text-[#8E8E93]">
                      {p.artworks_count} obra(s) ({p.published_artworks_count}{" "}
                      publicada(s)) · Contatos de recuperação:{" "}
                      {p.recovery_contacts.length}
                    </p>
                  </div>

                  <div className="flex flex-wrap gap-2">
                    <button
                      type="button"
                      onClick={() => {
                        setPinResetTarget(p);
                        setLastGeneratedPin(null);
                      }}
                      className="inline-flex items-center gap-1.5 rounded-lg border border-[#D0BD65]/35 bg-[#D0BD65]/10 px-3 py-1.5 font-mono text-[11px] text-[#D0BD65] uppercase hover:bg-[#D0BD65]/20 cursor-pointer"
                    >
                      <KeyRound className="size-3.5" /> Redefinir PIN
                    </button>

                    {p.status === "active" ? (
                      <button
                        type="button"
                        disabled={busyKey === `pstatus:${p.id}`}
                        onClick={() =>
                          void handleParticipantStatus(p, "restricted")
                        }
                        className="inline-flex items-center gap-1.5 rounded-lg border border-red-400/35 bg-red-500/10 px-3 py-1.5 font-mono text-[11px] text-red-200 uppercase hover:bg-red-500/20 cursor-pointer"
                      >
                        <ShieldAlert className="size-3.5" /> Restringir
                      </button>
                    ) : (
                      <button
                        type="button"
                        disabled={busyKey === `pstatus:${p.id}`}
                        onClick={() =>
                          void handleParticipantStatus(p, "active")
                        }
                        className="inline-flex items-center gap-1.5 rounded-lg border border-emerald-400/35 bg-emerald-500/10 px-3 py-1.5 font-mono text-[11px] text-emerald-200 uppercase hover:bg-emerald-500/20 cursor-pointer"
                      >
                        <ShieldCheck className="size-3.5" /> Reativar
                      </button>
                    )}
                  </div>
                </div>
              );
            })}
          </div>
        </section>
      ) : null}

      {/* ===================================================================== */}
      {/* ABA 3: TERRITÓRIOS (BAIRROS & CITY_MAPS)                               */}
      {/* ===================================================================== */}
      {activeTab === "territorios" && isAdmin ? (
        <section aria-label="Gestão de territórios e mapas" className="space-y-8">
          {/* Mapas Municipais SVG (city_maps) */}
          <div className="space-y-4">
            <h2 className="font-serif text-2xl text-[#F5F5F7]">
              Mapas Municipais SVG (city_maps)
            </h2>

            <div className="grid gap-3 md:grid-cols-2">
              {overview.city_maps.map((cm) => (
                <div
                  key={cm.id}
                  className="flex items-center justify-between gap-3 rounded-xl border border-white/[0.08] bg-[#111113] p-4"
                >
                  <div className="min-w-0">
                    <p className="font-medium text-sm text-[#F5F5F7]">
                      {cm.city_name} ({cm.state_code})
                    </p>
                    <p className="truncate font-mono text-[11px] text-[#8E8E93]">
                      {cm.svg_asset_path}
                    </p>
                  </div>
                  <button
                    type="button"
                    disabled={busyKey === `cm:${cm.id}`}
                    onClick={() =>
                      void handleUpsertCityMap(
                        {
                          state_code: cm.state_code,
                          city_name: cm.city_name,
                          city_slug: cm.city_slug,
                          svg_asset_path: cm.svg_asset_path,
                          map_active: !cm.map_active,
                        },
                        `cm:${cm.id}`
                      )
                    }
                    className={cn(
                      "shrink-0 rounded-lg border px-3 py-1.5 font-mono text-[11px] uppercase cursor-pointer",
                      cm.map_active
                        ? "border-emerald-400/35 bg-emerald-500/15 text-emerald-200"
                        : "border-white/15 bg-black/40 text-[#8E8E93]"
                    )}
                  >
                    {cm.map_active ? "Ativo" : "Inativo"}
                  </button>
                </div>
              ))}
            </div>

            <form
              onSubmit={(e) => {
                e.preventDefault();
                void handleUpsertCityMap(
                  {
                    state_code: cityMapForm.state_code,
                    city_name: cityMapForm.city_name,
                    city_slug: cityMapForm.city_slug,
                    svg_asset_path: cityMapForm.svg_asset_path,
                    map_active: cityMapForm.map_active,
                    reason: cityMapForm.reason || undefined,
                  },
                  "upsert-cm"
                );
              }}
              className="rounded-xl border border-white/[0.08] bg-[#111113] p-4 space-y-3"
            >
              <p className="font-mono text-[11px] tracking-[0.14em] text-[#D0BD65] uppercase">
                Ativar / cadastrar mapa SVG municipal
              </p>
              <div className="grid gap-3 sm:grid-cols-4">
                <select
                  aria-label="UF do mapa municipal"
                  value={cityMapForm.state_code}
                  onChange={(e) =>
                    setCityMapForm((p) => ({ ...p, state_code: e.target.value }))
                  }
                  className="rounded-lg border border-white/15 bg-black px-3 py-2 font-mono text-xs text-[#F5F5F7]"
                >
                  {BRAZILIAN_STATES.map((uf) => (
                    <option key={uf.code} value={uf.code}>
                      {uf.code} — {uf.name}
                    </option>
                  ))}
                </select>
                <input
                  type="text"
                  required
                  value={cityMapForm.city_name}
                  onChange={(e) =>
                    setCityMapForm((p) => ({ ...p, city_name: e.target.value }))
                  }
                  placeholder="Nome da cidade (ex: Santos)"
                  className="rounded-lg border border-white/15 bg-black px-3 py-2 text-xs text-[#F5F5F7]"
                />
                <input
                  type="text"
                  required
                  value={cityMapForm.city_slug}
                  onChange={(e) =>
                    setCityMapForm((p) => ({ ...p, city_slug: e.target.value }))
                  }
                  placeholder="Slug (ex: santos)"
                  className="rounded-lg border border-white/15 bg-black px-3 py-2 font-mono text-xs text-[#F5F5F7]"
                />
                <input
                  type="text"
                  required
                  value={cityMapForm.svg_asset_path}
                  onChange={(e) =>
                    setCityMapForm((p) => ({
                      ...p,
                      svg_asset_path: e.target.value,
                    }))
                  }
                  placeholder="/maps/sp-santos.json"
                  className="rounded-lg border border-white/15 bg-black px-3 py-2 font-mono text-xs text-[#F5F5F7]"
                />
              </div>
              <div className="flex flex-wrap items-center justify-between gap-3">
                <label className="flex items-center gap-2 text-xs text-[#F5F5F7]">
                  <input
                    type="checkbox"
                    checked={cityMapForm.map_active}
                    onChange={(e) =>
                      setCityMapForm((p) => ({
                        ...p,
                        map_active: e.target.checked,
                      }))
                    }
                  />
                  Ativar imediatamente na Camada 2 de /dominio
                </label>
                <button
                  type="submit"
                  disabled={busyKey === "upsert-cm"}
                  className="rounded-lg bg-white px-4 py-1.5 font-mono text-xs font-medium text-[#09090B] uppercase cursor-pointer"
                >
                  Salvar city_map
                </button>
              </div>
            </form>
          </div>

          {/* Cadastro e listagem de bairros */}
          <div className="space-y-4">
            <h2 className="font-serif text-2xl text-[#F5F5F7]">
              Bairros &amp; Geometrias ({overview.neighborhoods.length})
            </h2>

            <form
              onSubmit={(e) => void handleCreateNeighborhood(e)}
              className="rounded-xl border border-white/[0.08] bg-[#111113] p-4 space-y-3"
            >
              <p className="font-mono text-[11px] tracking-[0.14em] text-[#D0BD65] uppercase">
                Cadastrar novo bairro (unicidade por UF + cidade + slug)
              </p>
              <div className="grid gap-3 sm:grid-cols-4">
                <select
                  aria-label="UF do novo bairro"
                  value={nbForm.state_code}
                  onChange={(e) =>
                    setNbForm((p) => ({ ...p, state_code: e.target.value }))
                  }
                  className="rounded-lg border border-white/15 bg-black px-3 py-2 font-mono text-xs text-[#F5F5F7]"
                >
                  {BRAZILIAN_STATES.map((uf) => (
                    <option key={uf.code} value={uf.code}>
                      {uf.code} — {uf.name}
                    </option>
                  ))}
                </select>
                <input
                  type="text"
                  required
                  value={nbForm.city_name}
                  onChange={(e) =>
                    setNbForm((p) => ({ ...p, city_name: e.target.value }))
                  }
                  placeholder="Cidade (ex: Salvador)"
                  className="rounded-lg border border-white/15 bg-black px-3 py-2 text-xs text-[#F5F5F7]"
                />
                <input
                  type="text"
                  required
                  value={nbForm.name}
                  onChange={(e) =>
                    setNbForm((p) => ({ ...p, name: e.target.value }))
                  }
                  placeholder="Bairro (ex: Rio Vermelho)"
                  className="rounded-lg border border-white/15 bg-black px-3 py-2 text-xs text-[#F5F5F7]"
                />
                <input
                  type="text"
                  value={nbForm.svg_region_id}
                  onChange={(e) =>
                    setNbForm((p) => ({ ...p, svg_region_id: e.target.value }))
                  }
                  placeholder="svg_region_id (opcional)"
                  className="rounded-lg border border-white/15 bg-black px-3 py-2 font-mono text-xs text-[#F5F5F7]"
                />
              </div>
              <button
                type="submit"
                disabled={busyKey === "create-nb"}
                className="rounded-lg bg-white px-4 py-1.5 font-mono text-xs font-medium text-[#09090B] uppercase cursor-pointer"
              >
                Cadastrar bairro
              </button>
            </form>

            <input
              type="search"
              value={territoryQuery}
              onChange={(e) => setTerritoryQuery(e.target.value)}
              placeholder="Filtrar bairros por UF, cidade ou nome..."
              aria-label="Filtrar bairros"
              className="w-full rounded-lg border border-white/15 bg-[#111113] px-3.5 py-2 text-sm text-[#F5F5F7] sm:max-w-md"
            />

            <div className="max-h-[460px] overflow-y-auto rounded-xl border border-white/[0.08] divide-y divide-white/[0.06]">
              {filteredNeighborhoods.slice(0, 120).map((nb) => (
                <div
                  key={nb.id}
                  className="flex items-center justify-between gap-3 bg-[#111113] px-4 py-3 text-xs"
                >
                  <div className="min-w-0">
                    <p className="font-medium text-[#F5F5F7]">
                      {nb.name}{" "}
                      <span className="font-mono text-[#8E8E93]">
                        · {nb.city_name} / {nb.state_code}
                      </span>
                    </p>
                    <p className="font-mono text-[11px] text-[#8E8E93]">
                      Geometrias PostGIS: {nb.boundary_count} · Obras:{" "}
                      {nb.artworks_count}
                      {nb.svg_region_id ? ` · SVG: ${nb.svg_region_id}` : ""}
                    </p>
                  </div>
                  <button
                    type="button"
                    disabled={busyKey === `nb:${nb.id}`}
                    onClick={() =>
                      void handleToggleNeighborhood(nb.id, !nb.active)
                    }
                    className={cn(
                      "shrink-0 rounded-lg border px-2.5 py-1 font-mono text-[10px] uppercase cursor-pointer",
                      nb.active
                        ? "border-emerald-400/35 bg-emerald-500/10 text-emerald-200"
                        : "border-white/15 bg-black/40 text-[#8E8E93]"
                    )}
                  >
                    {nb.active ? "Ativo" : "Inativo"}
                  </button>
                </div>
              ))}
            </div>
          </div>
        </section>
      ) : null}

      {/* ===================================================================== */}
      {/* ABA 4: MÉTRICAS HISTÓRICAS & AUDIT LOGS                                */}
      {/* ===================================================================== */}
      {activeTab === "metricas" ? (
        <section aria-label="Métricas e logs administrativos" className="space-y-8">
          <div className="flex flex-wrap items-center justify-between gap-3">
            <h2 className="font-serif text-2xl text-[#F5F5F7]">
              Métricas da Temporada {overview.month}
            </h2>
            <select
              aria-label="Selecionar temporada das métricas"
              value={overview.month}
              onChange={(e) => void refreshOverview(e.target.value)}
              className="rounded-lg border border-white/15 bg-[#111113] px-3 py-2 font-mono text-xs text-[#F5F5F7]"
            >
              {overview.available_months.map((m) => (
                <option key={m} value={m}>
                  {m}
                </option>
              ))}
            </select>
          </div>

          <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            <div className="rounded-xl border border-white/[0.08] bg-[#111113] p-4 space-y-1">
              <p className="font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
                Obras publicadas / pendentes
              </p>
              <p className="font-serif text-3xl text-[#F5F5F7]">
                {overview.metrics.artworks_by_status.published} /{" "}
                {overview.metrics.artworks_by_status.pending}
              </p>
              <p className="font-mono text-[11px] text-[#8E8E93]">
                Ocultas: {overview.metrics.artworks_by_status.hidden} · Prints:{" "}
                {overview.metrics.prints_available_count}
              </p>
            </div>

            <div className="rounded-xl border border-white/[0.08] bg-[#111113] p-4 space-y-1">
              <p className="font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
                Participantes (ativos / restritos)
              </p>
              <p className="font-serif text-3xl text-[#F5F5F7]">
                {overview.metrics.participants_active} /{" "}
                {overview.metrics.participants_restricted}
              </p>
              <p className="font-mono text-[11px] text-[#8E8E93]">
                Bairros ativos: {overview.metrics.active_neighborhoods} · Mapas
                SVG: {overview.metrics.active_city_maps}
              </p>
            </div>

            <div className="rounded-xl border border-white/[0.08] bg-[#111113] p-4 space-y-1">
              <p className="font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
                Influência Geral / Territorial
              </p>
              <p className="font-serif text-3xl text-[#F5F5F7]">
                {overview.metrics.scans_counted_general} /{" "}
                {overview.metrics.scans_counted_territorial}
              </p>
              <p className="font-mono text-[11px] text-[#8E8E93]">
                Não localizada: {overview.metrics.scans_non_localized_general} ·
                Taxa GPS: {overview.metrics.localization_rate_pct}%
              </p>
            </div>

            <div className="rounded-xl border border-white/[0.08] bg-[#111113] p-4 space-y-1">
              <p className="font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
                Geometrias &amp; Rejeições
              </p>
              <p className="font-serif text-3xl text-[#F5F5F7]">
                {overview.metrics.active_boundaries}
              </p>
              <p className="font-mono text-[11px] text-[#8E8E93]">
                Eventos rejeitados/dup:{" "}
                {overview.metrics.scans_rejected_or_duplicate}
              </p>
            </div>
          </div>

          {/* Trilha de Auditoria (admin_audit_logs) */}
          <div className="space-y-3">
            <h3 className="font-serif text-2xl text-[#F5F5F7]">
              Trilha de Auditoria (admin_audit_logs)
            </h3>

            {overview.audit_logs.length === 0 ? (
              <p className="rounded-xl border border-white/[0.08] bg-[#111113] p-6 text-sm text-[#8E8E93]">
                Nenhuma operação administrativa registrada ainda.
              </p>
            ) : (
              <div className="overflow-x-auto rounded-xl border border-white/[0.08]">
                <table className="w-full text-left text-xs">
                  <thead className="border-b border-white/[0.08] bg-[#141418] font-mono text-[10px] text-[#8E8E93] uppercase">
                    <tr>
                      <th className="px-4 py-3">Data</th>
                      <th className="px-4 py-3">Ação</th>
                      <th className="px-4 py-3">Entidade</th>
                      <th className="px-4 py-3">Alterações</th>
                      <th className="px-4 py-3">Justificativa</th>
                    </tr>
                  </thead>
                  <tbody className="divide-y divide-white/[0.06] bg-[#111113]">
                    {overview.audit_logs.map((log) => (
                      <tr key={log.id}>
                        <td className="whitespace-nowrap px-4 py-3 font-mono text-[#8E8E93]">
                          {formatDateTime(log.created_at)}
                        </td>
                        <td className="whitespace-nowrap px-4 py-3 font-mono text-[#D0BD65]">
                          {log.action}
                        </td>
                        <td className="whitespace-nowrap px-4 py-3 font-mono text-[#F5F5F7]">
                          {log.entity_type} · {log.entity_id.slice(0, 8)}
                        </td>
                        <td className="max-w-xs truncate px-4 py-3 font-mono text-[11px] text-[#8E8E93]">
                          {JSON.stringify(log.changes)}
                        </td>
                        <td className="px-4 py-3 text-[#F5F5F7]/85">
                          {log.reason ?? "—"}
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            )}
          </div>
        </section>
      ) : null}
      {/* ABA 4B: ARTES QR */}
      {activeTab === "artes_qr" && isAdmin ? <AdminQrTemplatesTab /> : null}
      {/* ABA FEED: ACERVO EM FLUXO (estritamente admin) */}
      {activeTab === "feed" && isAdmin ? <AdminFeedTab /> : null}
      {/* ABA ACERVO: ARQUIVOS LIVRES VIA GOOGLE DRIVE (estritamente admin) */}
      {activeTab === "acervo" && isAdmin ? (
        <AdminAcervoTab artworks={overview.artworks} />
      ) : null}
    </div>
  );
}
