"use client";

import * as React from "react";
import { Upload, X } from "lucide-react";
import {
  FEED_CATEGORIES,
  FEED_CATEGORY_LABELS,
  FEED_MEDIA_LIMITS,
  FEED_MEDIA_TYPES,
  FEED_MEDIA_TYPE_LABELS,
  type FeedCategory,
  type FeedEntryDTO,
  type FeedMediaType,
} from "@/domain/types/feed";
import { formatDuration, formatFileSize } from "@/lib/feed/format";
import { cn } from "@/lib/utils";

export interface FeedEntryModalProps {
  readonly open: boolean;
  readonly onClose: () => void;
  readonly onCreated: (entry: FeedEntryDTO) => void;
}

function getFileMimeNormalized(file: File, slot: "video" | "image" | "thumbnail"): string {
  const raw = (file.type || "").trim().toLowerCase().split(";")[0]?.trim() ?? "";
  const lowerName = file.name.toLowerCase();
  if (slot === "video") {
    if (raw === "video/mp4" || raw === "video/webm" || raw === "video/quicktime") {
      return raw;
    }
    if (lowerName.endsWith(".mp4")) return "video/mp4";
    if (lowerName.endsWith(".webm")) return "video/webm";
    if (lowerName.endsWith(".mov")) return "video/quicktime";
    return raw || "video/mp4";
  }

  if (raw === "image/jpg") return "image/jpeg";
  if (raw === "image/jpeg" || raw === "image/png" || raw === "image/webp") {
    return raw;
  }
  if (lowerName.endsWith(".jpg") || lowerName.endsWith(".jpeg")) return "image/jpeg";
  if (lowerName.endsWith(".png")) return "image/png";
  if (lowerName.endsWith(".webp")) return "image/webp";
  return raw || "image/jpeg";
}

function extractLocalVideoDuration(file: File): Promise<number | null> {
  return new Promise((resolve) => {
    if (typeof window === "undefined" || typeof URL.createObjectURL !== "function") {
      resolve(null);
      return;
    }
    const video = document.createElement("video");
    const objectUrl = URL.createObjectURL(file);
    video.preload = "metadata";
    const cleanup = () => {
      URL.revokeObjectURL(objectUrl);
      video.removeAttribute("src");
    };
    video.onloadedmetadata = () => {
      const dur = Number.isFinite(video.duration) ? Math.round(video.duration) : null;
      cleanup();
      resolve(dur);
    };
    video.onerror = () => {
      cleanup();
      resolve(null);
    };
    video.src = objectUrl;
  });
}

async function uploadToFeedBucket(
  file: File,
  slot: "video" | "image" | "thumbnail"
): Promise<{ storagePath: string; publicUrl: string | null }> {
  const mimeType = getFileMimeNormalized(file, slot);
  const authRes = await fetch("/api/feed/upload-url", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      slot,
      filename: file.name,
      mime_type: mimeType,
      size_bytes: file.size,
    }),
  });
  const authData = (await authRes.json().catch(() => ({}))) as {
    ok?: boolean;
    message?: string;
    signed_url?: string;
    storage_path?: string;
    public_url?: string | null;
    content_type?: string;
  };
  if (!authRes.ok || !authData.signed_url || !authData.storage_path) {
    throw new Error(
      authData.message ?? "Não foi possível autorizar o envio do arquivo."
    );
  }

  const putRes = await fetch(authData.signed_url, {
    method: "PUT",
    headers: {
      "Content-Type": authData.content_type ?? mimeType,
      "x-upsert": "true",
    },
    body: file,
  });
  if (!putRes.ok) {
    throw new Error(
      putRes.status === 413
        ? "O arquivo ultrapassa o limite máximo permitido."
        : "Falha ao enviar o arquivo para o armazenamento do feed."
    );
  }

  return {
    storagePath: authData.storage_path,
    publicUrl: authData.public_url ?? null,
  };
}

export function FeedEntryModal({
  open,
  onClose,
  onCreated,
}: FeedEntryModalProps) {
  const [category, setCategory] = React.useState<FeedCategory>("video_local");
  const [mediaType, setMediaType] = React.useState<FeedMediaType>("video");
  const [title, setTitle] = React.useState("");
  const [note, setNote] = React.useState("");
  const [sourceName, setSourceName] = React.useState("");
  const [externalUrl, setExternalUrl] = React.useState("");
  const [highlightTimestamp, setHighlightTimestamp] = React.useState("");
  const [durationInput, setDurationInput] = React.useState("");
  const [mediaFile, setMediaFile] = React.useState<File | null>(null);
  const [thumbFile, setThumbFile] = React.useState<File | null>(null);
  const [detectedDuration, setDetectedDuration] = React.useState<number | null>(null);
  const [submitting, setSubmitting] = React.useState(false);
  const [statusLabel, setStatusLabel] = React.useState<string | null>(null);
  const [errorMsg, setErrorMsg] = React.useState<string | null>(null);

  const handleCategoryChange = React.useCallback((nextCat: FeedCategory) => {
    setCategory(nextCat);
    if (nextCat === "video_local") setMediaType("video");
    else if (nextCat === "nota") setMediaType("texto");
    else if (nextCat === "processo") setMediaType("imagem");
    else if (nextCat === "indicacao") setMediaType("artigo");
    setMediaFile(null);
    setDetectedDuration(null);
    setErrorMsg(null);
  }, []);

  React.useEffect(() => {
    if (!open) return;
    const onKeyDown = (e: KeyboardEvent) => {
      if (e.key === "Escape" && !submitting) {
        onClose();
      }
    };
    window.addEventListener("keydown", onKeyDown);
    return () => window.removeEventListener("keydown", onKeyDown);
  }, [open, onClose, submitting]);

  if (!open) return null;

  const handleMediaFileChange = async (
    e: React.ChangeEvent<HTMLInputElement>
  ) => {
    const file = e.target.files?.[0] ?? null;
    setErrorMsg(null);
    setMediaFile(file);
    setDetectedDuration(null);
    if (!file) return;

    if (category === "video_local") {
      if (file.size > FEED_MEDIA_LIMITS.maxVideoBytes) {
        setErrorMsg("O vídeo ultrapassa o limite máximo de 50 MB.");
        setMediaFile(null);
        return;
      }
      const dur = await extractLocalVideoDuration(file);
      if (dur !== null) {
        setDetectedDuration(dur);
        setDurationInput(String(dur));
      }
    } else if (file.size > FEED_MEDIA_LIMITS.maxImageBytes) {
      setErrorMsg("A imagem ultrapassa o limite máximo de 10 MB.");
      setMediaFile(null);
    }
  };

  const handleThumbFileChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0] ?? null;
    setErrorMsg(null);
    if (file && file.size > FEED_MEDIA_LIMITS.maxImageBytes) {
      setErrorMsg("A capa ultrapassa o limite máximo de 10 MB.");
      setThumbFile(null);
      return;
    }
    setThumbFile(file);
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setErrorMsg(null);

    if (category === "video_local" && !mediaFile) {
      setErrorMsg("Selecione um arquivo de vídeo local (MP4, WebM ou MOV até 50 MB).");
      return;
    }
    if (category === "indicacao" && !externalUrl.trim()) {
      setErrorMsg("Informe o link externo da indicação.");
      return;
    }

    setSubmitting(true);
    try {
      let mediaStoragePath: string | null = null;
      let fileSizeBytes: number | null = null;
      let thumbnailUrl: string | null = null;

      if (mediaFile) {
        const slot = category === "video_local" ? "video" : "image";
        setStatusLabel(
          slot === "video"
            ? "Enviando vídeo local para o acervo..."
            : "Enviando imagem de processo..."
        );
        const uploaded = await uploadToFeedBucket(mediaFile, slot);
        mediaStoragePath = uploaded.storagePath;
        fileSizeBytes = mediaFile.size;
      }

      if (thumbFile) {
        setStatusLabel("Enviando capa editorial...");
        const uploadedThumb = await uploadToFeedBucket(thumbFile, "thumbnail");
        thumbnailUrl = uploadedThumb.publicUrl ?? uploadedThumb.storagePath;
      }

      setStatusLabel("Gravando registro no feed...");
      const durationSeconds =
        durationInput.trim().length > 0
          ? Number(durationInput.trim())
          : detectedDuration;

      const res = await fetch("/api/feed", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          category,
          media_type: mediaType,
          title: title.trim(),
          note: note.trim(),
          source_name: sourceName.trim() || null,
          external_url:
            category === "indicacao" ? externalUrl.trim() || null : null,
          thumbnail_url: thumbnailUrl,
          media_storage_path: mediaStoragePath,
          duration_seconds:
            typeof durationSeconds === "number" && Number.isFinite(durationSeconds)
              ? durationSeconds
              : null,
          file_size_bytes: fileSizeBytes,
          highlight_timestamp:
            category === "indicacao" ? highlightTimestamp.trim() || null : null,
        }),
      });

      const data = (await res.json().catch(() => ({}))) as {
        ok?: boolean;
        message?: string;
        entry?: FeedEntryDTO;
      };
      if (!res.ok || !data.entry) {
        throw new Error(data.message ?? "Não foi possível publicar no feed.");
      }

      // Reset limpo
      setTitle("");
      setNote("");
      setSourceName("");
      setExternalUrl("");
      setHighlightTimestamp("");
      setDurationInput("");
      setMediaFile(null);
      setThumbFile(null);
      setDetectedDuration(null);
      onCreated(data.entry);
      onClose();
    } catch (err) {
      setErrorMsg(
        err instanceof Error ? err.message : "Erro inesperado ao publicar."
      );
    } finally {
      setSubmitting(false);
      setStatusLabel(null);
    }
  };

  return (
    <div
      role="dialog"
      aria-modal="true"
      aria-labelledby="feed-modal-title"
      className="fixed inset-0 z-50 flex items-center justify-center bg-black/80 p-4 backdrop-blur-xs"
    >
      <div className="flex max-h-[90vh] w-full max-w-2xl flex-col rounded-none border border-[#222222] bg-[#111111] text-[#f4f1ea]">
        {/* Header do Modal */}
        <div className="flex items-center justify-between border-b border-[#222222] px-6 py-4">
          <div>
            <p className="font-mono text-[10px] uppercase tracking-[0.22em] text-[#6FA3B8]">
              FEED · NOVO REGISTRO
            </p>
            <h2
              id="feed-modal-title"
              className="mt-1 font-serif text-2xl font-normal text-[#f4f1ea]"
            >
              Publicar no feed
            </h2>
          </div>
          <button
            type="button"
            onClick={onClose}
            disabled={submitting}
            aria-label="Fechar modal de publicação no feed"
            className="flex h-9 w-9 items-center justify-center rounded-none border border-[#222222] bg-[#0b0b0b] text-[#f4f1ea]/70 transition hover:border-[#f4f1ea]/40 hover:text-white cursor-pointer"
          >
            <X className="h-4 w-4" aria-hidden="true" />
          </button>
        </div>

        {/* Corpo rolável */}
        <form
          onSubmit={handleSubmit}
          className="flex-1 space-y-5 overflow-y-auto px-6 py-5"
        >
          {/* Seletor de categoria */}
          <div>
            <label className="mb-2 block font-mono text-[10px] uppercase tracking-[0.2em] text-[#f4f1ea]/60">
              Categoria
            </label>
            <div className="grid grid-cols-2 gap-2 sm:grid-cols-4">
              {FEED_CATEGORIES.map((cat) => {
                const active = category === cat;
                return (
                  <button
                    key={cat}
                    type="button"
                    onClick={() => handleCategoryChange(cat)}
                    className={cn(
                      "rounded-none border px-3 py-2 font-mono text-[11px] uppercase tracking-[0.14em] transition cursor-pointer",
                      active
                        ? "border-[#6FA3B8] bg-[rgba(111,163,184,0.14)] text-[#f4f1ea]"
                        : "border-[#222222] bg-[#0b0b0b] text-[#f4f1ea]/60 hover:border-[#f4f1ea]/35 hover:text-white"
                    )}
                  >
                    {FEED_CATEGORY_LABELS[cat]}
                  </button>
                );
              })}
            </div>
          </div>

          {/* Título + Tipo de mídia */}
          <div className="grid grid-cols-1 gap-4 sm:grid-cols-[1fr_170px]">
            <div>
              <label
                htmlFor="feed-title"
                className="mb-1.5 block font-mono text-[10px] uppercase tracking-[0.2em] text-[#f4f1ea]/60"
              >
                Título *
              </label>
              <input
                id="feed-title"
                type="text"
                required
                minLength={2}
                maxLength={180}
                value={title}
                onChange={(e) => setTitle(e.target.value)}
                placeholder="Ex.: Processo de gravação noturna no ateliê"
                className="w-full rounded-none border border-[#222222] bg-[#0b0b0b] px-3.5 py-2.5 text-sm text-[#f4f1ea] placeholder:text-[#f4f1ea]/30 focus:border-[#f4f1ea]/50 focus:outline-none"
              />
            </div>

            <div>
              <label
                htmlFor="feed-media-type"
                className="mb-1.5 block font-mono text-[10px] uppercase tracking-[0.2em] text-[#f4f1ea]/60"
              >
                Tipo de mídia
              </label>
              <select
                id="feed-media-type"
                value={mediaType}
                onChange={(e) => setMediaType(e.target.value as FeedMediaType)}
                className="w-full rounded-none border border-[#222222] bg-[#0b0b0b] px-3 py-2.5 font-mono text-xs uppercase text-[#f4f1ea] focus:border-[#f4f1ea]/50 focus:outline-none"
              >
                {FEED_MEDIA_TYPES.map((mt) => (
                  <option key={mt} value={mt} className="bg-[#111111]">
                    {FEED_MEDIA_TYPE_LABELS[mt]}
                  </option>
                ))}
              </select>
            </div>
          </div>

          {/* Nota curatorial */}
          <div>
            <label
              htmlFor="feed-note"
              className="mb-1.5 block font-mono text-[10px] uppercase tracking-[0.2em] text-[#f4f1ea]/60"
            >
              Nota editorial / autoral (2 a 4 linhas) *
            </label>
            <textarea
              id="feed-note"
              required
              rows={4}
              minLength={4}
              maxLength={1600}
              value={note}
              onChange={(e) => setNote(e.target.value)}
              placeholder="Contexto curatorial, por que este registro importa e o que observar."
              className="w-full rounded-none border border-[#222222] bg-[#0b0b0b] px-3.5 py-2.5 text-sm leading-relaxed text-[#f4f1ea] placeholder:text-[#f4f1ea]/30 focus:border-[#f4f1ea]/50 focus:outline-none"
            />
          </div>

          {/* Fonte / Autor */}
          <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
            <div>
              <label
                htmlFor="feed-source"
                className="mb-1.5 block font-mono text-[10px] uppercase tracking-[0.2em] text-[#f4f1ea]/60"
              >
                Fonte / Canal / Autor
              </label>
              <input
                id="feed-source"
                type="text"
                maxLength={140}
                value={sourceName}
                onChange={(e) => setSourceName(e.target.value)}
                placeholder="Ex.: Ateliê RUÍDO, Revista ZUM, Autor..."
                className="w-full rounded-none border border-[#222222] bg-[#0b0b0b] px-3.5 py-2.5 text-sm text-[#f4f1ea] placeholder:text-[#f4f1ea]/30 focus:border-[#f4f1ea]/50 focus:outline-none"
              />
            </div>

            {category === "indicacao" ? (
              <div>
                <label
                  htmlFor="feed-timestamp"
                  className="mb-1.5 block font-mono text-[10px] uppercase tracking-[0.2em] text-[#f4f1ea]/60"
                >
                  Trecho destacado (opcional)
                </label>
                <input
                  id="feed-timestamp"
                  type="text"
                  maxLength={24}
                  value={highlightTimestamp}
                  onChange={(e) => setHighlightTimestamp(e.target.value)}
                  placeholder="Ex.: 14:20"
                  className="w-full rounded-none border border-[#222222] bg-[#0b0b0b] px-3.5 py-2.5 font-mono text-sm text-[#f4f1ea] placeholder:text-[#f4f1ea]/30 focus:border-[#f4f1ea]/50 focus:outline-none"
                />
              </div>
            ) : (
              <div>
                <label
                  htmlFor="feed-duration"
                  className="mb-1.5 block font-mono text-[10px] uppercase tracking-[0.2em] text-[#f4f1ea]/60"
                >
                  Duração em segundos (opcional)
                </label>
                <input
                  id="feed-duration"
                  type="number"
                  min={0}
                  max={86400}
                  value={durationInput}
                  onChange={(e) => setDurationInput(e.target.value)}
                  placeholder="Ex.: 185"
                  className="w-full rounded-none border border-[#222222] bg-[#0b0b0b] px-3.5 py-2.5 font-mono text-sm text-[#f4f1ea] placeholder:text-[#f4f1ea]/30 focus:border-[#f4f1ea]/50 focus:outline-none"
                />
              </div>
            )}
          </div>

          {/* URL Externa (apenas para indicações) */}
          {category === "indicacao" ? (
            <div>
              <label
                htmlFor="feed-external-url"
                className="mb-1.5 block font-mono text-[10px] uppercase tracking-[0.2em] text-[#f4f1ea]/60"
              >
                Link externo (https://) *
              </label>
              <input
                id="feed-external-url"
                type="url"
                required
                value={externalUrl}
                onChange={(e) => setExternalUrl(e.target.value)}
                placeholder="https://..."
                className="w-full rounded-none border border-[#222222] bg-[#0b0b0b] px-3.5 py-2.5 font-mono text-xs text-[#f4f1ea] placeholder:text-[#f4f1ea]/30 focus:border-[#f4f1ea]/50 focus:outline-none"
              />
            </div>
          ) : null}

          {/* Upload de mídia local (Vídeo local ou Imagem de processo) */}
          {category === "video_local" || category === "processo" ? (
            <div className="border border-[#222222] bg-[#0b0b0b] p-4 space-y-2">
              <label
                htmlFor="feed-media-file"
                className="flex items-center gap-2 font-mono text-[10px] uppercase tracking-[0.2em] text-[#6FA3B8]"
              >
                <Upload className="h-3.5 w-3.5" aria-hidden="true" />
                <span>
                  {category === "video_local"
                    ? "Arquivo de vídeo local (MP4, WebM ou MOV · até 50 MB) *"
                    : "Imagem de processo local (JPG, PNG ou WebP · até 10 MB)"}
                </span>
              </label>
              <input
                id="feed-media-file"
                type="file"
                accept={
                  category === "video_local"
                    ? "video/mp4,video/webm,video/quicktime,.mp4,.webm,.mov"
                    : "image/jpeg,image/png,image/webp,.jpg,.jpeg,.png,.webp"
                }
                onChange={handleMediaFileChange}
                className="block w-full text-xs text-[#f4f1ea]/75 file:mr-3 file:rounded-none file:border file:border-[#222222] file:bg-[#111111] file:px-3 file:py-1.5 file:font-mono file:text-[10px] file:uppercase file:tracking-[0.14em] file:text-[#f4f1ea] hover:file:border-[#6FA3B8]"
              />
              {mediaFile ? (
                <p className="font-mono text-[11px] text-[#f4f1ea]/65">
                  Selecionado: {mediaFile.name} ({formatFileSize(mediaFile.size)})
                  {detectedDuration !== null
                    ? ` · ${formatDuration(detectedDuration)}`
                    : ""}
                </p>
              ) : null}
            </div>
          ) : null}

          {/* Capa opcional */}
          <div className="border border-[#222222] bg-[#0b0b0b] p-4 space-y-2">
            <label
              htmlFor="feed-thumb-file"
              className="block font-mono text-[10px] uppercase tracking-[0.2em] text-[#f4f1ea]/60"
            >
              Capa / Thumbnail local opcional (JPG, PNG ou WebP · até 10 MB)
            </label>
            <input
              id="feed-thumb-file"
              type="file"
              accept="image/jpeg,image/png,image/webp,.jpg,.jpeg,.png,.webp"
              onChange={handleThumbFileChange}
              className="block w-full text-xs text-[#f4f1ea]/75 file:mr-3 file:rounded-none file:border file:border-[#222222] file:bg-[#111111] file:px-3 file:py-1.5 file:font-mono file:text-[10px] file:uppercase file:tracking-[0.14em] file:text-[#f4f1ea] hover:file:border-[#f4f1ea]/40"
            />
            {thumbFile ? (
              <p className="font-mono text-[11px] text-[#f4f1ea]/65">
                Capa: {thumbFile.name} ({formatFileSize(thumbFile.size)})
              </p>
            ) : null}
          </div>

          {errorMsg ? (
            <p
              role="alert"
              className="border border-red-500/60 bg-red-500/10 px-3.5 py-2.5 font-mono text-xs text-[#f4f1ea]"
            >
              {errorMsg}
            </p>
          ) : null}

          {/* Ações */}
          <div className="flex flex-wrap items-center justify-end gap-3 border-t border-[#222222] pt-4">
            <button
              type="button"
              onClick={onClose}
              disabled={submitting}
              className="rounded-none border border-[#222222] bg-[#0b0b0b] px-4 py-2.5 font-mono text-[11px] uppercase tracking-[0.16em] text-[#f4f1ea]/70 transition hover:border-[#f4f1ea]/40 hover:text-white cursor-pointer"
            >
              Cancelar
            </button>
            <button
              type="submit"
              disabled={submitting}
              className="rounded-none border border-[#6FA3B8] bg-[#6FA3B8] px-5 py-2.5 font-mono text-[11px] font-medium uppercase tracking-[0.16em] text-[#0c0c0c] transition hover:bg-[#94C5D8] hover:border-[#94C5D8] disabled:opacity-50 cursor-pointer"
            >
              {submitting ? (statusLabel ?? "Publicando...") : "+ PUBLICAR NO FEED"}
            </button>
          </div>
        </form>
      </div>
    </div>
  );
}
