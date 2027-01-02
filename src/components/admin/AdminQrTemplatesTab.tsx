"use client";

import * as React from "react";
import Link from "next/link";
import {
  Check,
  Copy,
  Download,
  ExternalLink,
  Eye,
  EyeOff,
  ImagePlus,
  Pencil,
  QrCode,
  RefreshCw,
  Save,
  Trash2,
  X,
} from "lucide-react";
import type { AdminQrPromoTemplateDTO } from "@/domain/types/qr-templates";
import {
  computeAndValidateQrPlacement,
  QR_TEMPLATE_LIMITS,
} from "@/domain/schemas/qr-templates.schema";
import {
  exportQrTemplateCanvasToJpeg,
  generateQrSourceCanvas,
  getCalibratedQrPreset,
  loadTemplateImageForCanvas,
  pointerEventToNormalizedQrPosition,
  renderQrTemplateToCanvas,
} from "@/lib/circulation/qr-template-canvas";
import {
  normalizeQuarantineContentType,
  uploadFileToQuarantineSignedUrl,
} from "@/lib/circulation/quarantine-upload";

const ADMIN_PREVIEW_SAMPLE_QR_URL = "https://iskra-kappa.vercel.app/q/ISKRA2026";

interface QrPlacementPreviewProps {
  readonly imageUrl: string;
  readonly imageWidth: number;
  readonly imageHeight: number;
  readonly qrXRatio: number;
  readonly qrYRatio: number;
  readonly qrSizeRatio: number;
  readonly qrQuietZone: boolean;
  readonly interactive?: boolean;
  readonly exportFilename?: string;
  readonly onChangePosition?: (nextX: number, nextY: number) => void;
}

/**
 * Preview unificado baseado em `<canvas>` usando `renderQrTemplateToCanvas`
 * (Fonte Única de Verdade idêntica à exportação `.jpg`).
 */
function QrPlacementPreview({
  imageUrl,
  imageWidth,
  imageHeight,
  qrXRatio,
  qrYRatio,
  qrSizeRatio,
  qrQuietZone,
  interactive = false,
  exportFilename,
  onChangePosition,
}: QrPlacementPreviewProps) {
  const canvasRef = React.useRef<HTMLCanvasElement | null>(null);
  const templateImgRef = React.useRef<HTMLImageElement | null>(null);
  const qrCanvasRef = React.useRef<HTMLCanvasElement | null>(null);
  const draggingRef = React.useRef(false);
  const [canvasReady, setCanvasReady] = React.useState(false);
  const [exporting, setExporting] = React.useState(false);

  const redraw = React.useCallback(
    (showGuide: boolean) => {
      const canvas = canvasRef.current;
      const tplImg = templateImgRef.current;
      const qrSource = qrCanvasRef.current;
      if (!canvas || !tplImg || !qrSource) return;

      renderQrTemplateToCanvas({
        canvas,
        templateImage: tplImg,
        qrSource,
        placement: { qrXRatio, qrYRatio, qrSizeRatio },
        showEditorGuide: showGuide,
      });
    },
    [qrXRatio, qrYRatio, qrSizeRatio]
  );

  React.useEffect(() => {
    let cancelled = false;

    Promise.all([
      loadTemplateImageForCanvas(imageUrl),
      generateQrSourceCanvas({
        qrUrl: ADMIN_PREVIEW_SAMPLE_QR_URL,
        qrQuietZone,
        targetSizePx: Math.max(256, Math.round(imageWidth * qrSizeRatio)),
      }),
    ])
      .then(([img, qrCanvas]) => {
        if (cancelled) return;
        templateImgRef.current = img;
        qrCanvasRef.current = qrCanvas;
        setCanvasReady(true);
        const canvas = canvasRef.current;
        if (canvas) {
          renderQrTemplateToCanvas({
            canvas,
            templateImage: img,
            qrSource: qrCanvas,
            placement: { qrXRatio, qrYRatio, qrSizeRatio },
            showEditorGuide: interactive,
          });
        }
      })
      .catch(() => {
        if (!cancelled) {
          setCanvasReady(false);
        }
      });

    return () => {
      cancelled = true;
    };
    // Recarrega imagem/QR apenas quando URL ou quietZone mudam; coordenadas redesenham abaixo
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [imageUrl, qrQuietZone]);

  React.useEffect(() => {
    if (!canvasReady) return;
    redraw(interactive);
  }, [canvasReady, interactive, redraw]);

  const emitFromPointer = React.useCallback(
    (clientX: number, clientY: number) => {
      if (!onChangePosition || !canvasRef.current) return;
      const pos = pointerEventToNormalizedQrPosition({
        clientX,
        clientY,
        rect: canvasRef.current.getBoundingClientRect(),
        qrSizeRatio,
      });
      if (pos) {
        onChangePosition(pos.qrXRatio, pos.qrYRatio);
      }
    },
    [onChangePosition, qrSizeRatio]
  );

  const handleExportSampleJpg = async () => {
    const canvas = canvasRef.current;
    if (!canvas || !canvasReady) return;
    setExporting(true);
    try {
      redraw(false);
      await exportQrTemplateCanvasToJpeg(
        canvas,
        exportFilename || "ruido-qr-preview.jpg",
        0.95
      );
    } finally {
      redraw(interactive);
      setExporting(false);
    }
  };

  const aspectRatio =
    imageWidth > 0 && imageHeight > 0 ? `${imageWidth} / ${imageHeight}` : "1 / 1";

  return (
    <div className="mx-auto w-full max-w-[340px] space-y-2">
      <div
        style={{ aspectRatio }}
        className="relative w-full overflow-hidden border border-[#222222] bg-[#0b0b0b] select-none"
      >
        <canvas
          ref={canvasRef}
          aria-label="Prévia da arte-base com posicionamento do QR Code"
          data-testid="qr-template-preview-canvas"
          onPointerDown={(e) => {
            if (!interactive) return;
            draggingRef.current = true;
            if (typeof e.currentTarget.setPointerCapture === "function") {
              try {
                e.currentTarget.setPointerCapture(e.pointerId);
              } catch {
                // Ignora em eventos sintéticos
              }
            }
            emitFromPointer(e.clientX, e.clientY);
          }}
          onPointerMove={(e) => {
            if (!interactive || !draggingRef.current) return;
            emitFromPointer(e.clientX, e.clientY);
          }}
          onPointerUp={(e) => {
            if (!interactive) return;
            draggingRef.current = false;
            if (
              typeof e.currentTarget.hasPointerCapture === "function" &&
              e.currentTarget.hasPointerCapture(e.pointerId)
            ) {
              e.currentTarget.releasePointerCapture(e.pointerId);
            }
          }}
          className={`block h-auto w-full ${
            interactive ? "cursor-crosshair touch-none" : ""
          }`}
        />
        {!canvasReady ? (
          // Fallback discreto enquanto carrega o bitmap no canvas (ou em JSDOM sem drawImage real)
          // eslint-disable-next-line @next/next/no-img-element
          <img
            src={imageUrl}
            alt="Carregando prévia da arte-base"
            draggable={false}
            className="pointer-events-none absolute inset-0 h-full w-full object-contain opacity-70"
          />
        ) : null}
      </div>

      {exportFilename && canvasReady ? (
        <button
          type="button"
          onClick={() => void handleExportSampleJpg()}
          disabled={exporting}
          className="inline-flex w-full items-center justify-center gap-1.5 border border-[#222222] bg-[#111111] px-3 py-1.5 font-mono text-[10px] tracking-[0.14em] text-[#f4f1ea]/80 uppercase transition hover:border-[#6FA3B8] hover:text-white disabled:opacity-50 cursor-pointer"
        >
          <Download className="size-3" aria-hidden="true" />
          <span>{exporting ? "Exportando..." : "Baixar teste (.jpg)"}</span>
        </button>
      ) : null}
    </div>
  );
}

function formatFileSizeMb(bytes: number): string {
  const mb = bytes / (1024 * 1024);
  if (mb >= 0.1) {
    return `${mb.toFixed(1).replace(".", ",")} MB`;
  }
  return `${Math.max(1, Math.round(bytes / 1024))} KB`;
}

function resolveTemplateImageMime(file: File): string | null {
  const raw = file.type.trim().toLowerCase();
  const normalized = raw === "image/jpg" ? "image/jpeg" : raw;
  if (
    normalized === "image/png" ||
    normalized === "image/jpeg" ||
    normalized === "image/webp"
  ) {
    return normalized;
  }
  const lowerName = file.name.trim().toLowerCase();
  if (lowerName.endsWith(".png")) return "image/png";
  if (lowerName.endsWith(".jpg") || lowerName.endsWith(".jpeg")) {
    return "image/jpeg";
  }
  if (lowerName.endsWith(".webp")) return "image/webp";
  return null;
}

function evaluatePlacementStatus(
  width: number,
  height: number,
  x: number,
  y: number,
  size: number
): { ok: true; left: number; top: number; size: number } | { ok: false; error: string } {
  try {
    const px = computeAndValidateQrPlacement({
      imageWidth: width,
      imageHeight: height,
      qrXRatio: x,
      qrYRatio: y,
      qrSizeRatio: size,
    });
    return { ok: true, ...px };
  } catch (err) {
    return {
      ok: false,
      error: err instanceof Error ? err.message : "Posicionamento inválido.",
    };
  }
}

export function AdminQrTemplatesTab() {
  const [templates, setTemplates] = React.useState<AdminQrPromoTemplateDTO[]>([]);
  const [loading, setLoading] = React.useState(true);
  const [busyKey, setBusyKey] = React.useState<string | null>(null);
  const [feedback, setFeedback] = React.useState<{
    type: "ok" | "error";
    text: string;
  } | null>(null);

  // Estado do formulário de criação
  const [name, setName] = React.useState("");
  const [description, setDescription] = React.useState("");
  const [displayOrder, setDisplayOrder] = React.useState(0);
  const [active, setActive] = React.useState(true);
  const [qrXRatio, setQrXRatio] = React.useState(0.32);
  const [qrYRatio, setQrYRatio] = React.useState(0.58);
  const [qrSizeRatio, setQrSizeRatio] = React.useState(0.36);
  const [qrQuietZone, setQrQuietZone] = React.useState(true);

  const [selectedFile, setSelectedFile] = React.useState<File | null>(null);
  const [previewUrl, setPreviewUrl] = React.useState<string | null>(null);
  const [previewDims, setPreviewDims] = React.useState<{
    width: number;
    height: number;
  } | null>(null);
  const [uploadStepText, setUploadStepText] = React.useState<string | null>(
    null
  );

  // Estado de edição inline
  const [editingId, setEditingId] = React.useState<string | null>(null);
  const [editDraft, setEditDraft] = React.useState<{
    name: string;
    description: string;
    qr_x_ratio: number;
    qr_y_ratio: number;
    qr_size_ratio: number;
    qr_quiet_zone: boolean;
    active: boolean;
    display_order: number;
  } | null>(null);

  const fetchTemplatesData = React.useCallback(async () => {
    const res = await fetch("/api/admin/qr-templates", { cache: "no-store" });
    const data = (await res.json().catch(() => null)) as {
      ok?: boolean;
      templates?: AdminQrPromoTemplateDTO[];
      message?: string;
    } | null;
    if (!res.ok || !data?.ok || !Array.isArray(data.templates)) {
      throw new Error(
        data?.message ?? "Não foi possível carregar as artes de divulgação."
      );
    }
    return data.templates;
  }, []);

  const loadTemplates = React.useCallback(async () => {
    setLoading(true);
    try {
      const next = await fetchTemplatesData();
      setTemplates(next);
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao carregar artes QR.",
      });
    } finally {
      setLoading(false);
    }
  }, [fetchTemplatesData]);

  React.useEffect(() => {
    let cancelled = false;
    fetchTemplatesData()
      .then((next) => {
        if (!cancelled) {
          setTemplates(next);
          setLoading(false);
        }
      })
      .catch((err) => {
        if (!cancelled) {
          setFeedback({
            type: "error",
            text:
              err instanceof Error ? err.message : "Erro ao carregar artes QR.",
          });
          setLoading(false);
        }
      });
    return () => {
      cancelled = true;
    };
  }, [fetchTemplatesData]);

  React.useEffect(() => {
    return () => {
      if (previewUrl) URL.revokeObjectURL(previewUrl);
    };
  }, [previewUrl]);

  const handleFileChange = (event: React.ChangeEvent<HTMLInputElement>) => {
    const file = event.target.files?.[0] ?? null;
    event.target.value = "";
    if (!file) return;

    setFeedback(null);

    if (!resolveTemplateImageMime(file)) {
      setFeedback({
        type: "error",
        text: `Formato não suportado em "${file.name}". Envie apenas PNG, JPEG ou WebP.`,
      });
      return;
    }

    if (file.size === 0) {
      setFeedback({
        type: "error",
        text: "O arquivo selecionado está vazio.",
      });
      return;
    }

    if (file.size > QR_TEMPLATE_LIMITS.maxImageSizeBytes) {
      setFeedback({
        type: "error",
        text: `A imagem "${file.name}" tem ${formatFileSizeMb(file.size)} e excede o limite máximo de 10 MB.`,
      });
      return;
    }

    const objectUrl = URL.createObjectURL(file);
    const probe = new Image();
    probe.onload = () => {
      if (
        probe.naturalWidth > QR_TEMPLATE_LIMITS.maxDimensionPx ||
        probe.naturalHeight > QR_TEMPLATE_LIMITS.maxDimensionPx
      ) {
        URL.revokeObjectURL(objectUrl);
        setFeedback({
          type: "error",
          text: `A imagem (${probe.naturalWidth}×${probe.naturalHeight}px) excede o limite máximo de ${QR_TEMPLATE_LIMITS.maxDimensionPx}×${QR_TEMPLATE_LIMITS.maxDimensionPx}px.`,
        });
        return;
      }
      setPreviewUrl((prev) => {
        if (prev) URL.revokeObjectURL(prev);
        return objectUrl;
      });
      setSelectedFile(file);
      setPreviewDims({
        width: probe.naturalWidth,
        height: probe.naturalHeight,
      });
      setFeedback(null);
    };
    probe.onerror = () => {
      URL.revokeObjectURL(objectUrl);
      setFeedback({
        type: "error",
        text: "Não foi possível ler a imagem selecionada. Use PNG, JPEG ou WebP.",
      });
    };
    probe.src = objectUrl;
  };

  const createPlacementStatus = previewDims
    ? evaluatePlacementStatus(
        previewDims.width,
        previewDims.height,
        qrXRatio,
        qrYRatio,
        qrSizeRatio
      )
    : null;

  const handleCreateSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setFeedback(null);

    if (!selectedFile) {
      setFeedback({
        type: "error",
        text: "Selecione a imagem-base da arte antes de salvar.",
      });
      return;
    }

    const resolvedMime = resolveTemplateImageMime(selectedFile);
    if (!resolvedMime) {
      setFeedback({
        type: "error",
        text: "Formato não suportado. Envie apenas PNG, JPEG ou WebP.",
      });
      return;
    }

    if (selectedFile.size > QR_TEMPLATE_LIMITS.maxImageSizeBytes) {
      setFeedback({
        type: "error",
        text: `A imagem excede o limite máximo de 10 MB (${formatFileSizeMb(selectedFile.size)}).`,
      });
      return;
    }

    if (createPlacementStatus && !createPlacementStatus.ok) {
      setFeedback({ type: "error", text: createPlacementStatus.error });
      return;
    }

    setBusyKey("create");
    try {
      // Etapa 1: solicitar URL assinada na quarentena privada do Supabase Storage (até 10 MB sem limite de 4,5 MB da Vercel)
      setUploadStepText("1/3 · Autorizando envio seguro...");
      const urlRes = await fetch("/api/admin/qr-templates/upload-url", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          fileName: selectedFile.name,
          mimeType: resolvedMime,
          fileSize: selectedFile.size,
        }),
      });
      const urlData = (await urlRes.json().catch(() => null)) as {
        ok?: boolean;
        uploadUrl?: string;
        path?: string;
        message?: string;
      } | null;

      if (urlRes.status === 401 || urlRes.status === 403) {
        throw new Error(
          "Sua sessão administrativa expirou ou não tem permissão. Faça login novamente em /admin/login."
        );
      }

      if (!urlRes.ok || !urlData?.ok || !urlData.uploadUrl || !urlData.path) {
        throw new Error(
          urlData?.message ?? "Não foi possível autorizar o envio da imagem."
        );
      }

      // Etapa 2: PUT direto no Supabase Storage (quarentena privada) com normalização MIME + retentativa automática
      setUploadStepText("2/3 · Enviando imagem-base para o Storage...");
      const safeContentType = normalizeQuarantineContentType({
        file: selectedFile,
        declaredMime: resolvedMime,
        slot: "image",
      });
      await uploadFileToQuarantineSignedUrl({
        signedUrl: urlData.uploadUrl,
        file: selectedFile,
        contentType: safeContentType,
      });

      // Etapa 3: finalizar cadastro via JSON (validação sharp + geometria + auditoria + limpeza da quarentena)
      setUploadStepText(
        "3/3 · Validando imagem, encaixe do QR e salvando arte..."
      );
      const res = await fetch("/api/admin/qr-templates", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          quarantinePath: urlData.path,
          name: name.trim(),
          description: description.trim() || null,
          qrXRatio,
          qrYRatio,
          qrSizeRatio,
          qrQuietZone,
          active,
          displayOrder,
        }),
      });
      const data = (await res.json().catch(() => null)) as {
        ok?: boolean;
        message?: string;
      } | null;

      if (res.status === 401 || res.status === 403) {
        throw new Error(
          "Sua sessão administrativa expirou. Faça login novamente em /admin/login."
        );
      }

      if (!res.ok || !data?.ok) {
        throw new Error(
          data?.message ?? "Não foi possível cadastrar a arte de divulgação."
        );
      }

      setName("");
      setDescription("");
      setDisplayOrder((prev) => prev + 1);
      setSelectedFile(null);
      setPreviewDims(null);
      setPreviewUrl((prev) => {
        if (prev) URL.revokeObjectURL(prev);
        return null;
      });
      setFeedback({
        type: "ok",
        text: "Arte de divulgação cadastrada e auditada com sucesso.",
      });
      await loadTemplates();
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao salvar arte.",
      });
    } finally {
      setUploadStepText(null);
      setBusyKey(null);
    }
  };

  const handleToggleActive = async (tpl: AdminQrPromoTemplateDTO) => {
    setBusyKey(`toggle:${tpl.id}`);
    setFeedback(null);
    try {
      const res = await fetch(`/api/admin/qr-templates/${tpl.id}`, {
        method: "PATCH",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ active: !tpl.active }),
      });
      const data = (await res.json().catch(() => null)) as {
        ok?: boolean;
        message?: string;
      } | null;
      if (!res.ok || !data?.ok) {
        throw new Error(data?.message ?? "Não foi possível alterar o status.");
      }
      setFeedback({
        type: "ok",
        text: !tpl.active
          ? `Arte "${tpl.name}" ativada para os artistas.`
          : `Arte "${tpl.name}" desativada.`,
      });
      await loadTemplates();
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao atualizar status.",
      });
    } finally {
      setBusyKey(null);
    }
  };

  const startEditing = (tpl: AdminQrPromoTemplateDTO) => {
    setEditingId(tpl.id);
    setEditDraft({
      name: tpl.name,
      description: tpl.description ?? "",
      qr_x_ratio: tpl.qrXRatio,
      qr_y_ratio: tpl.qrYRatio,
      qr_size_ratio: tpl.qrSizeRatio,
      qr_quiet_zone: tpl.qrQuietZone,
      active: tpl.active,
      display_order: tpl.displayOrder,
    });
  };

  const handleSaveEdit = async (tpl: AdminQrPromoTemplateDTO) => {
    if (!editDraft) return;
    const status = evaluatePlacementStatus(
      tpl.imageWidth,
      tpl.imageHeight,
      editDraft.qr_x_ratio,
      editDraft.qr_y_ratio,
      editDraft.qr_size_ratio
    );
    if (!status.ok) {
      setFeedback({ type: "error", text: status.error });
      return;
    }

    setBusyKey(`edit:${tpl.id}`);
    setFeedback(null);
    try {
      const res = await fetch(`/api/admin/qr-templates/${tpl.id}`, {
        method: "PATCH",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          name: editDraft.name.trim(),
          description: editDraft.description.trim() || null,
          qr_x_ratio: editDraft.qr_x_ratio,
          qr_y_ratio: editDraft.qr_y_ratio,
          qr_size_ratio: editDraft.qr_size_ratio,
          qr_quiet_zone: editDraft.qr_quiet_zone,
          active: editDraft.active,
          display_order: editDraft.display_order,
        }),
      });
      const data = (await res.json().catch(() => null)) as {
        ok?: boolean;
        message?: string;
      } | null;
      if (!res.ok || !data?.ok) {
        throw new Error(data?.message ?? "Falha ao salvar edição da arte.");
      }
      setEditingId(null);
      setEditDraft(null);
      setFeedback({
        type: "ok",
        text: `Posicionamento e dados da arte "${editDraft.name}" salvos.`,
      });
      await loadTemplates();
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao salvar alterações.",
      });
    } finally {
      setBusyKey(null);
    }
  };

  const handleDelete = async (tpl: AdminQrPromoTemplateDTO) => {
    const confirmed = window.confirm(
      `Excluir definitivamente a arte "${tpl.name}" e remover sua imagem do Storage?`
    );
    if (!confirmed) return;

    setBusyKey(`delete:${tpl.id}`);
    setFeedback(null);
    try {
      const res = await fetch(`/api/admin/qr-templates/${tpl.id}`, {
        method: "DELETE",
      });
      const data = (await res.json().catch(() => null)) as {
        ok?: boolean;
        message?: string;
      } | null;
      if (!res.ok || !data?.ok) {
        throw new Error(data?.message ?? "Falha ao excluir arte.");
      }
      if (editingId === tpl.id) {
        setEditingId(null);
        setEditDraft(null);
      }
      setFeedback({
        type: "ok",
        text: `Arte "${tpl.name}" removida com limpeza de Storage e auditoria.`,
      });
      await loadTemplates();
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao remover arte.",
      });
    } finally {
      setBusyKey(null);
    }
  };

  const activeCount = templates.filter((t) => t.active).length;
  const [copiedSinalLink, setCopiedSinalLink] = React.useState(false);

  const handleCopySinalLink = async () => {
    const fullUrl =
      typeof window !== "undefined" && window.location?.origin
        ? `${window.location.origin}/sinal`
        : "/sinal";
    try {
      await navigator.clipboard.writeText(fullUrl);
      setCopiedSinalLink(true);
      window.setTimeout(() => setCopiedSinalLink(false), 2200);
    } catch {
      setFeedback({
        type: "error",
        text: `Não foi possível copiar automaticamente. Link institucional: ${fullUrl}`,
      });
    }
  };

  return (
    <section aria-label="Gestão de Artes de Divulgação do QR Code" className="space-y-8">
      {/* QR Code Institucional permanente da rota /sinal (lambes e adesivos da Ruído) */}
      <div
        data-testid="admin-sinal-qr-card"
        className="flex flex-col gap-5 rounded-2xl border border-[#6FA3B8]/35 bg-[#111113] p-5 sm:flex-row sm:items-center sm:justify-between"
      >
        <div className="flex items-center gap-4">
          <div className="size-24 shrink-0 overflow-hidden rounded-lg border border-white/15 bg-white p-1.5 sm:size-28">
            {/* eslint-disable-next-line @next/next/no-img-element */}
            <img
              src="/api/admin/sinal-qr?format=svg&preview=1"
              alt="QR Code institucional da rota /sinal"
              className="size-full object-contain"
            />
          </div>

          <div className="min-w-0 space-y-1.5">
            <p className="inline-flex items-center gap-1.5 font-mono text-[10px] tracking-[0.16em] text-[#94C5D8] uppercase">
              <QrCode className="size-3.5 shrink-0" aria-hidden="true" />
              <span>QR Code Institucional · /sinal</span>
            </p>
            <h2 className="font-serif text-xl text-[#F5F5F7] sm:text-2xl">
              Boas-vindas da Ruído na rua
            </h2>
            <p className="max-w-md text-xs leading-relaxed text-[#8E8E93]">
              QR permanente apontando para <code className="font-mono text-[#F5F5F7]">/sinal</code>{" "}
              (sem obra específica), pronto para imprimir em lambes e adesivos institucionais.
            </p>
          </div>
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <a
            href="/api/admin/sinal-qr?format=png"
            download="ruido-qr-sinal.png"
            className="inline-flex items-center gap-1.5 rounded-lg bg-white px-3.5 py-2 font-mono text-[11px] font-medium text-[#09090B] uppercase hover:opacity-90"
          >
            <Download className="size-3.5" aria-hidden="true" />
            <span>Baixar PNG</span>
          </a>
          <a
            href="/api/admin/sinal-qr?format=svg"
            download="ruido-qr-sinal.svg"
            className="inline-flex items-center gap-1.5 rounded-lg border border-white/20 bg-[#16161A] px-3.5 py-2 font-mono text-[11px] text-[#F5F5F7] uppercase hover:border-white/50"
          >
            <Download className="size-3.5" aria-hidden="true" />
            <span>Baixar SVG</span>
          </a>
          <button
            type="button"
            onClick={() => void handleCopySinalLink()}
            className="inline-flex items-center gap-1.5 rounded-lg border border-[#6FA3B8]/35 bg-[#6FA3B8]/10 px-3 py-2 font-mono text-[11px] text-[#94C5D8] uppercase hover:bg-[#6FA3B8]/20 cursor-pointer"
          >
            {copiedSinalLink ? (
              <>
                <Check className="size-3.5" aria-hidden="true" />
                <span>Link copiado</span>
              </>
            ) : (
              <>
                <Copy className="size-3.5" aria-hidden="true" />
                <span>Copiar link</span>
              </>
            )}
          </button>
          <Link
            href="/sinal"
            className="inline-flex items-center gap-1 rounded-lg border border-white/10 px-3 py-2 font-mono text-[11px] text-[#8E8E93] uppercase hover:border-white/30 hover:text-[#F5F5F7]"
          >
            <span>Abrir /sinal</span>
            <ExternalLink className="size-3" aria-hidden="true" />
          </Link>
        </div>
      </div>
      <div className="flex flex-wrap items-center justify-between gap-3 rounded-xl border border-white/[0.08] bg-[#111113] p-4">
        <div className="space-y-1">
          <p className="inline-flex items-center gap-2 font-mono text-xs text-[#D0BD65] uppercase tracking-[0.14em]">
            <QrCode className="size-3.5" aria-hidden="true" />
            <span>Artes de Divulgação do QR Code</span>
          </p>
          <p className="text-xs text-[#8E8E93]">
            <strong className="text-[#F5F5F7] tabular-nums">
              {activeCount} {activeCount === 1 ? "arte ativa" : "artes ativas"}
            </strong>{" "}
            — recomendado manter de 3 a 5 opções além do QR cru (PNG/SVG). Apenas
            o QR Code da obra é sobreposto, sem textos dinâmicos.
          </p>
        </div>

        <button
          type="button"
          onClick={() => void loadTemplates()}
          disabled={loading}
          className="inline-flex items-center gap-1.5 rounded-lg border border-white/15 bg-[#16161A] px-3 py-1.5 font-mono text-[11px] text-[#F5F5F7] uppercase hover:border-white/40 cursor-pointer disabled:opacity-50"
        >
          <RefreshCw
            className={`size-3.5 ${loading ? "animate-spin" : ""}`}
            aria-hidden="true"
          />
          <span>Atualizar</span>
        </button>
      </div>

      {feedback ? (
        <div
          role={feedback.type === "error" ? "alert" : "status"}
          className={`rounded-xl border px-4 py-3 font-mono text-xs ${
            feedback.type === "error"
              ? "border-red-400/40 bg-red-500/10 text-red-200"
              : "border-emerald-400/40 bg-emerald-500/10 text-emerald-200"
          }`}
        >
          {feedback.text}
        </div>
      ) : null}

      {/* Formulário de upload e posicionamento ao vivo */}
      <form
        onSubmit={handleCreateSubmit}
        className="grid gap-6 rounded-2xl border border-white/[0.08] bg-[#111113] p-5 lg:grid-cols-[1.15fr_1fr]"
      >
        <div className="space-y-4">
          <h2 className="font-serif text-2xl text-[#F5F5F7]">
            Adicionar nova arte-base
          </h2>

          <label className="flex cursor-pointer items-center justify-center gap-2 rounded-xl border border-dashed border-white/20 bg-[#09090B] px-4 py-5 text-center text-xs text-[#8E8E93] transition-colors hover:border-white/50 hover:text-[#F5F5F7]">
            <ImagePlus className="size-4 shrink-0" aria-hidden="true" />
            <span>
              {selectedFile
                ? `${selectedFile.name} — ${previewDims?.width ?? "?"}×${previewDims?.height ?? "?"}px · ${formatFileSizeMb(selectedFile.size)}`
                : "Selecionar imagem-base (PNG, JPEG ou WebP · até 10 MB · máx. 4096px)"}
            </span>
            <input
              type="file"
              aria-label="Selecionar imagem-base da arte QR"
              accept="image/png,image/jpeg,image/webp,.png,.jpg,.jpeg,.webp"
              onChange={handleFileChange}
              className="sr-only"
            />
          </label>

          <div className="grid gap-3 sm:grid-cols-2">
            <label className="block space-y-1 text-xs">
              <span className="font-medium text-[#F5F5F7]">Nome da arte *</span>
              <input
                type="text"
                required
                minLength={2}
                maxLength={100}
                value={name}
                onChange={(e) => setName(e.target.value)}
                placeholder="Ex.: Lambe Urbano, Story Vertical"
                className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 text-sm text-[#F5F5F7] focus:border-white focus:outline-none"
              />
            </label>

            <label className="block space-y-1 text-xs">
              <span className="font-medium text-[#F5F5F7]">Ordem de exibição</span>
              <input
                type="number"
                min={0}
                max={9999}
                value={displayOrder}
                onChange={(e) => setDisplayOrder(Number(e.target.value) || 0)}
                className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 font-mono text-sm text-[#F5F5F7] focus:border-white focus:outline-none"
              />
            </label>
          </div>

          <label className="block space-y-1 text-xs">
            <span className="font-medium text-[#F5F5F7]">
              Descrição de uso (opcional)
            </span>
            <input
              type="text"
              maxLength={300}
              value={description}
              onChange={(e) => setDescription(e.target.value)}
              placeholder="Ex.: Ideal para adesivo 10×15cm ou Story 9:16"
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 text-sm text-[#F5F5F7] focus:border-white focus:outline-none"
            />
          </label>

          {/* Controles de posicionamento proporcional */}
          <div className="space-y-3 rounded-xl border border-white/10 bg-[#09090B] p-4">
            <p className="font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
              Posicionamento proporcional do QR Code (ou clique/arraste na prévia)
            </p>

            <div className="grid gap-3 sm:grid-cols-3">
              <label className="block space-y-1 text-xs">
                <span className="flex justify-between font-mono text-[11px] text-[#8E8E93]">
                  <span>Posição X</span>
                  <strong className="text-[#F5F5F7]">
                    {(qrXRatio * 100).toFixed(1)}%
                  </strong>
                </span>
                <input
                  type="range"
                  aria-label="Posição X do QR"
                  min={0}
                  max={0.92}
                  step={0.0001}
                  value={qrXRatio}
                  onChange={(e) => setQrXRatio(Number(e.target.value))}
                  className="w-full accent-[#6FA3B8]"
                />
                <input
                  type="number"
                  aria-label="Valor numérico Posição X do QR"
                  step={0.0001}
                  min={0}
                  max={0.9999}
                  value={qrXRatio}
                  onChange={(e) => setQrXRatio(Number(e.target.value))}
                  className="w-full rounded border border-white/10 bg-[#111113] px-2 py-1 font-mono text-xs text-[#F5F5F7]"
                />
              </label>

              <label className="block space-y-1 text-xs">
                <span className="flex justify-between font-mono text-[11px] text-[#8E8E93]">
                  <span>Posição Y</span>
                  <strong className="text-[#F5F5F7]">
                    {(qrYRatio * 100).toFixed(1)}%
                  </strong>
                </span>
                <input
                  type="range"
                  aria-label="Posição Y do QR"
                  min={0}
                  max={0.92}
                  step={0.0001}
                  value={qrYRatio}
                  onChange={(e) => setQrYRatio(Number(e.target.value))}
                  className="w-full accent-[#6FA3B8]"
                />
                <input
                  type="number"
                  aria-label="Valor numérico Posição Y do QR"
                  step={0.0001}
                  min={0}
                  max={0.9999}
                  value={qrYRatio}
                  onChange={(e) => setQrYRatio(Number(e.target.value))}
                  className="w-full rounded border border-white/10 bg-[#111113] px-2 py-1 font-mono text-xs text-[#F5F5F7]"
                />
              </label>

              <label className="block space-y-1 text-xs">
                <span className="flex justify-between font-mono text-[11px] text-[#8E8E93]">
                  <span>Tamanho QR</span>
                  <strong className="text-[#F5F5F7]">
                    {(qrSizeRatio * 100).toFixed(1)}%
                  </strong>
                </span>
                <input
                  type="range"
                  aria-label="Tamanho do QR"
                  min={0.08}
                  max={0.95}
                  step={0.0001}
                  value={qrSizeRatio}
                  onChange={(e) => setQrSizeRatio(Number(e.target.value))}
                  className="w-full accent-[#6FA3B8]"
                />
                <input
                  type="number"
                  aria-label="Valor numérico Tamanho do QR"
                  step={0.0001}
                  min={0.08}
                  max={0.95}
                  value={qrSizeRatio}
                  onChange={(e) => setQrSizeRatio(Number(e.target.value))}
                  className="w-full rounded border border-white/10 bg-[#111113] px-2 py-1 font-mono text-xs text-[#F5F5F7]"
                />
              </label>
            </div>

            <div className="flex flex-wrap gap-4 pt-1 text-xs">
              <label className="inline-flex items-center gap-2 cursor-pointer">
                <input
                  type="checkbox"
                  checked={qrQuietZone}
                  onChange={(e) => setQrQuietZone(e.target.checked)}
                  className="accent-[#6FA3B8]"
                />
                <span className="text-[#F5F5F7]">
                  Margem branca de leitura (recomendado em fundos escuros)
                </span>
              </label>

              <label className="inline-flex items-center gap-2 cursor-pointer">
                <input
                  type="checkbox"
                  checked={active}
                  onChange={(e) => setActive(e.target.checked)}
                  className="accent-[#6FA3B8]"
                />
                <span className="text-[#F5F5F7]">Ativa imediatamente</span>
              </label>
            </div>

            {createPlacementStatus ? (
              createPlacementStatus.ok ? (
                <p className="font-mono text-[11px] text-emerald-300">
                  Encaixe válido: QR {createPlacementStatus.size}×
                  {createPlacementStatus.size}px em x={createPlacementStatus.left}
                  px, y={createPlacementStatus.top}px (arte{" "}
                  {previewDims?.width}×{previewDims?.height}px).
                </p>
              ) : (
                <p role="alert" className="font-mono text-[11px] text-red-300">
                  {createPlacementStatus.error}
                </p>
              )
            ) : null}
          </div>

          {uploadStepText ? (
            <p
              role="status"
              className="rounded-lg border border-white/15 bg-[#16161A] px-3.5 py-2 font-mono text-[11px] text-[#F5F5F7]"
            >
              {uploadStepText}
            </p>
          ) : null}

          <button
            type="submit"
            disabled={
              busyKey === "create" ||
              !selectedFile ||
              Boolean(createPlacementStatus && !createPlacementStatus.ok)
            }
            className="inline-flex items-center gap-2 rounded-xl bg-white px-5 py-2.5 font-mono text-xs font-medium tracking-[0.12em] text-[#09090B] uppercase hover:opacity-90 disabled:opacity-40 cursor-pointer"
          >
            <Save className="size-3.5" aria-hidden="true" />
            <span>
              {busyKey === "create" ? "Salvando arte..." : "Salvar arte QR"}
            </span>
          </button>
        </div>

        {/* Coluna de prévia ao vivo */}
        <div className="flex flex-col items-center justify-center rounded-xl border border-white/[0.08] bg-[#09090B] p-4">
          {previewUrl && previewDims ? (
            <div className="w-full space-y-2 text-center">
              <p className="font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
                Prévia ao vivo · arraste para posicionar o QR
              </p>
              <QrPlacementPreview
                imageUrl={previewUrl}
                imageWidth={previewDims.width}
                imageHeight={previewDims.height}
                qrXRatio={qrXRatio}
                qrYRatio={qrYRatio}
                qrSizeRatio={qrSizeRatio}
                qrQuietZone={qrQuietZone}
                interactive
                exportFilename={`${name.trim() || "ruido-template"}-teste.jpg`}
                onChangePosition={(nx, ny) => {
                  setQrXRatio(nx);
                  setQrYRatio(ny);
                }}
              />
            </div>
          ) : (
            <div className="space-y-2 py-12 text-center text-xs text-[#8E8E93]">
              <QrCode className="mx-auto size-8 opacity-40" aria-hidden="true" />
              <p>Selecione uma imagem-base para ajustar o encaixe do QR Code.</p>
            </div>
          )}
        </div>
      </form>

      {/* Lista de artes cadastradas */}
      <div className="space-y-4">
        <h2 className="font-serif text-2xl text-[#F5F5F7]">
          Artes cadastradas ({templates.length})
        </h2>

        {loading ? (
          <div className="h-32 animate-pulse rounded-xl border border-white/10 bg-[#111113]" />
        ) : templates.length === 0 ? (
          <div className="rounded-xl border border-white/[0.08] bg-[#111113] p-6 text-center text-xs text-[#8E8E93]">
            Nenhuma arte cadastrada ainda. Envie a primeira arte acima — enquanto
            não houver artes ativas, os artistas continuam baixando normalmente o
            QR Code cru em PNG e SVG.
          </div>
        ) : (
          <div className="grid gap-5 md:grid-cols-2">
            {templates.map((tpl) => {
              const isEditing = editingId === tpl.id && editDraft !== null;
              const editStatus =
                isEditing && editDraft
                  ? evaluatePlacementStatus(
                      tpl.imageWidth,
                      tpl.imageHeight,
                      editDraft.qr_x_ratio,
                      editDraft.qr_y_ratio,
                      editDraft.qr_size_ratio
                    )
                  : null;

              return (
                <article
                  key={tpl.id}
                  className="space-y-4 rounded-2xl border border-white/[0.08] bg-[#111113] p-4"
                >
                  <div className="flex items-start justify-between gap-3">
                    <div className="min-w-0">
                      <div className="flex flex-wrap items-center gap-2">
                        <h3 className="truncate font-serif text-xl text-[#F5F5F7]">
                          {tpl.name}
                        </h3>
                        <span
                          className={`rounded-full border px-2 py-0.5 font-mono text-[10px] uppercase ${
                            tpl.active
                              ? "border-emerald-400/30 bg-emerald-400/10 text-emerald-300"
                              : "border-white/15 bg-white/5 text-[#8E8E93]"
                          }`}
                        >
                          {tpl.active ? "Ativa" : "Inativa"}
                        </span>
                      </div>
                      <p className="font-mono text-[11px] text-[#8E8E93]">
                        /{tpl.slug} · {tpl.imageWidth}×{tpl.imageHeight}px · ordem{" "}
                        {tpl.displayOrder}
                      </p>
                      {tpl.description ? (
                        <p className="mt-1 text-xs text-[#8E8E93]">
                          {tpl.description}
                        </p>
                      ) : null}
                    </div>

                    <div className="flex shrink-0 items-center gap-1.5">
                      <button
                        type="button"
                        onClick={() =>
                          isEditing ? setEditingId(null) : startEditing(tpl)
                        }
                        aria-label={`Editar arte ${tpl.name}`}
                        className="rounded-lg border border-white/15 bg-[#16161A] p-2 text-[#F5F5F7] hover:border-white/40 cursor-pointer"
                      >
                        {isEditing ? (
                          <X className="size-3.5" aria-hidden="true" />
                        ) : (
                          <Pencil className="size-3.5" aria-hidden="true" />
                        )}
                      </button>

                      <button
                        type="button"
                        disabled={busyKey === `toggle:${tpl.id}`}
                        onClick={() => void handleToggleActive(tpl)}
                        aria-label={
                          tpl.active
                            ? `Desativar arte ${tpl.name}`
                            : `Ativar arte ${tpl.name}`
                        }
                        className="rounded-lg border border-white/15 bg-[#16161A] p-2 text-[#F5F5F7] hover:border-white/40 cursor-pointer disabled:opacity-50"
                      >
                        {tpl.active ? (
                          <EyeOff className="size-3.5" aria-hidden="true" />
                        ) : (
                          <Eye className="size-3.5" aria-hidden="true" />
                        )}
                      </button>

                      <button
                        type="button"
                        disabled={busyKey === `delete:${tpl.id}`}
                        onClick={() => void handleDelete(tpl)}
                        aria-label={`Excluir arte ${tpl.name}`}
                        className="rounded-lg border border-red-400/25 bg-red-500/10 p-2 text-red-200 hover:border-red-400/60 cursor-pointer disabled:opacity-50"
                      >
                        <Trash2 className="size-3.5" aria-hidden="true" />
                      </button>
                    </div>
                  </div>

                  <QrPlacementPreview
                    imageUrl={tpl.imageUrl}
                    imageWidth={tpl.imageWidth}
                    imageHeight={tpl.imageHeight}
                    qrXRatio={
                      isEditing && editDraft ? editDraft.qr_x_ratio : tpl.qrXRatio
                    }
                    qrYRatio={
                      isEditing && editDraft ? editDraft.qr_y_ratio : tpl.qrYRatio
                    }
                    qrSizeRatio={
                      isEditing && editDraft
                        ? editDraft.qr_size_ratio
                        : tpl.qrSizeRatio
                    }
                    qrQuietZone={
                      isEditing && editDraft
                        ? editDraft.qr_quiet_zone
                        : tpl.qrQuietZone
                    }
                    interactive={isEditing}
                    exportFilename={`ruido-${tpl.slug}-teste.jpg`}
                    onChangePosition={(nx, ny) =>
                      setEditDraft((prev) =>
                        prev ? { ...prev, qr_x_ratio: nx, qr_y_ratio: ny } : prev
                      )
                    }
                  />

                  {isEditing && editDraft ? (
                    <form
                      onSubmit={(e) => {
                        e.preventDefault();
                        void handleSaveEdit(tpl);
                      }}
                      aria-label={`Formulário de edição de ${tpl.name}`}
                      className="space-y-3 rounded-xl border border-white/10 bg-[#09090B] p-3.5"
                    >
                      {(() => {
                        const preset =
                          getCalibratedQrPreset(tpl.slug) ??
                          getCalibratedQrPreset(tpl.name);
                        if (!preset) return null;
                        return (
                          <button
                            type="button"
                            onClick={() =>
                              setEditDraft({
                                ...editDraft,
                                qr_x_ratio: preset.qrXRatio,
                                qr_y_ratio: preset.qrYRatio,
                                qr_size_ratio: preset.qrSizeRatio,
                                qr_quiet_zone: preset.qrQuietZone,
                              })
                            }
                            className="w-full border border-[rgba(111,163,184,0.35)] bg-[rgba(111,163,184,0.14)] px-3 py-1.5 font-mono text-[10px] tracking-[0.14em] text-[#f4f1ea] uppercase transition hover:bg-[#6FA3B8] hover:text-[#0c0c0c] cursor-pointer"
                          >
                            Aplicar encaixe calibrado ({preset.label})
                          </button>
                        );
                      })()}
                      <div className="grid gap-2.5 sm:grid-cols-2">
                        <label className="block space-y-1 text-xs">
                          <span className="text-[#8E8E93]">Nome</span>
                          <input
                            type="text"
                            required
                            minLength={2}
                            maxLength={100}
                            value={editDraft.name}
                            onChange={(e) =>
                              setEditDraft({ ...editDraft, name: e.target.value })
                            }
                            className="w-full rounded border border-white/15 bg-[#111113] px-2.5 py-1.5 text-xs text-[#F5F5F7]"
                          />
                        </label>
                        <label className="block space-y-1 text-xs">
                          <span className="text-[#8E8E93]">Ordem</span>
                          <input
                            type="number"
                            min={0}
                            max={9999}
                            value={editDraft.display_order}
                            onChange={(e) =>
                              setEditDraft({
                                ...editDraft,
                                display_order: Number(e.target.value) || 0,
                              })
                            }
                            className="w-full rounded border border-white/15 bg-[#111113] px-2.5 py-1.5 font-mono text-xs text-[#F5F5F7]"
                          />
                        </label>
                      </div>

                      <div className="grid gap-2.5 sm:grid-cols-3">
                        <label className="block space-y-1 text-[11px] font-mono text-[#8E8E93]">
                          <span>X ({(editDraft.qr_x_ratio * 100).toFixed(1)}%)</span>
                          <input
                            type="range"
                            min={0}
                            max={0.92}
                            step={0.0001}
                            value={editDraft.qr_x_ratio}
                            onChange={(e) =>
                              setEditDraft({
                                ...editDraft,
                                qr_x_ratio: Number(e.target.value),
                              })
                            }
                            className="w-full accent-[#6FA3B8]"
                          />
                          <input
                            type="number"
                            aria-label={`Editar Posição X de ${tpl.name}`}
                            step={0.0001}
                            min={0}
                            max={0.9999}
                            value={editDraft.qr_x_ratio}
                            onChange={(e) =>
                              setEditDraft({
                                ...editDraft,
                                qr_x_ratio: Number(e.target.value),
                              })
                            }
                            className="w-full rounded border border-white/10 bg-[#111113] px-2 py-1 font-mono text-xs text-[#F5F5F7]"
                          />
                        </label>
                        <label className="block space-y-1 text-[11px] font-mono text-[#8E8E93]">
                          <span>Y ({(editDraft.qr_y_ratio * 100).toFixed(1)}%)</span>
                          <input
                            type="range"
                            min={0}
                            max={0.92}
                            step={0.0001}
                            value={editDraft.qr_y_ratio}
                            onChange={(e) =>
                              setEditDraft({
                                ...editDraft,
                                qr_y_ratio: Number(e.target.value),
                              })
                            }
                            className="w-full accent-[#6FA3B8]"
                          />
                          <input
                            type="number"
                            aria-label={`Editar Posição Y de ${tpl.name}`}
                            step={0.0001}
                            min={0}
                            max={0.9999}
                            value={editDraft.qr_y_ratio}
                            onChange={(e) =>
                              setEditDraft({
                                ...editDraft,
                                qr_y_ratio: Number(e.target.value),
                              })
                            }
                            className="w-full rounded border border-white/10 bg-[#111113] px-2 py-1 font-mono text-xs text-[#F5F5F7]"
                          />
                        </label>
                        <label className="block space-y-1 text-[11px] font-mono text-[#8E8E93]">
                          <span>
                            Tamanho ({(editDraft.qr_size_ratio * 100).toFixed(1)}%)
                          </span>
                          <input
                            type="range"
                            min={0.08}
                            max={0.95}
                            step={0.0001}
                            value={editDraft.qr_size_ratio}
                            onChange={(e) =>
                              setEditDraft({
                                ...editDraft,
                                qr_size_ratio: Number(e.target.value),
                              })
                            }
                            className="w-full accent-[#6FA3B8]"
                          />
                          <input
                            type="number"
                            aria-label={`Editar Tamanho QR de ${tpl.name}`}
                            step={0.0001}
                            min={0.08}
                            max={0.95}
                            value={editDraft.qr_size_ratio}
                            onChange={(e) =>
                              setEditDraft({
                                ...editDraft,
                                qr_size_ratio: Number(e.target.value),
                              })
                            }
                            className="w-full rounded border border-white/10 bg-[#111113] px-2 py-1 font-mono text-xs text-[#F5F5F7]"
                          />
                        </label>
                      </div>

                      <label className="inline-flex items-center gap-2 text-xs text-[#F5F5F7] cursor-pointer">
                        <input
                          type="checkbox"
                          checked={editDraft.qr_quiet_zone}
                          onChange={(e) =>
                            setEditDraft({
                              ...editDraft,
                              qr_quiet_zone: e.target.checked,
                            })
                          }
                          className="accent-[#6FA3B8]"
                        />
                        <span>Margem branca de leitura</span>
                      </label>

                      {editStatus && !editStatus.ok ? (
                        <p className="font-mono text-[11px] text-red-300">
                          {editStatus.error}
                        </p>
                      ) : null}

                      <div className="flex justify-end gap-2">
                        <button
                          type="button"
                          onClick={() => {
                            setEditingId(null);
                            setEditDraft(null);
                          }}
                          className="rounded-lg border border-white/15 px-3 py-1.5 font-mono text-[11px] text-[#8E8E93] uppercase cursor-pointer"
                        >
                          Cancelar
                        </button>
                        <button
                          type="submit"
                          disabled={
                            busyKey === `edit:${tpl.id}` ||
                            Boolean(editStatus && !editStatus.ok)
                          }
                          className="inline-flex items-center gap-1.5 rounded-lg bg-white px-3.5 py-1.5 font-mono text-[11px] font-medium text-[#09090B] uppercase cursor-pointer disabled:opacity-40"
                        >
                          <Check className="size-3.5" aria-hidden="true" />
                          <span>Salvar ajustes</span>
                        </button>
                      </div>
                    </form>
                  ) : null}
                </article>
              );
            })}
          </div>
        )}
      </div>
    </section>
  );
}
