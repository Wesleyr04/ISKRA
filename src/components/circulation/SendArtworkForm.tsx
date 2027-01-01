"use client";

import * as React from "react";
import Link from "next/link";
import {
  CheckCircle2,
  Copy,
  Download,
  Eye,
  EyeOff,
  ImagePlus,
  KeyRound,
  Music,
  Plus,
  RefreshCw,
  Trash2,
} from "lucide-react";
import {
  buildDailyArtworkLimitMessage,
  DAILY_ARTWORK_LIMIT_REACHED_CODE,
  DEFAULT_MAX_ARTWORKS_PER_PARTICIPANT_PER_DAY,
  V4_MEDIA_LIMITS,
} from "@/domain/schemas/circulation.schema";
import type { Neighborhood } from "@/domain/types/circulation";
import type { PublicQrPromoTemplateDTO } from "@/domain/types/qr-templates";
import { isGenericMunicipalNeighborhood } from "@/lib/circulation/location-format";
import { optimizeImageForUpload } from "@/lib/circulation/client-image-optimizer";
import {
  normalizeQuarantineContentType,
  uploadFileToQuarantineSignedUrl,
} from "@/lib/circulation/quarantine-upload";
import { CityCombobox } from "@/components/ui/CityCombobox";
import {
  DEFAULT_VULGO_COLOR,
  resolveSafeVulgoColor,
} from "@/lib/circulation/vulgo-palette";
import { ArtworkQrKitSection } from "./ArtworkQrKitSection";
import { VulgoColorPicker } from "./VulgoColorPicker";

export interface MunicipalCityOption {
  readonly state_code: string;
  readonly city_slug: string;
  readonly city_name: string;
}

export interface SendArtworkFormProps {
  neighborhoods: readonly Neighborhood[];
  municipalCities?: readonly MunicipalCityOption[];
  qrTemplates?: readonly PublicQrPromoTemplateDTO[];
  storageSource: "supabase" | "preview";
  /** Recibo exclusivamente público reconstruído no servidor via `/enviar?publicada=[slug]`. */
  initialSubmitted?: SubmittedArtworkResult | null;
  /** Slug presente na query `?publicada=...` para apoio de recuperação via `sessionStorage`. */
  initialSubmittedSlug?: string | null;
}

interface VulgoCheckState {
  readonly display_vulgo: string;
  readonly vulgo_slug: string;
  readonly available: boolean;
  readonly restricted: boolean;
  readonly artworks_today_count?: number;
  readonly max_artworks_per_day?: number;
  readonly suggested_accent_color: string;
}

export interface SubmittedArtworkResult {
  readonly artwork_id: string;
  readonly slug: string;
  readonly title?: string;
  readonly qr_code: string;
  readonly qr_url: string;
  readonly status: string;
  readonly participant: {
    readonly vulgo: string;
    readonly vulgo_slug: string;
    readonly accent_color: string;
  };
  readonly qr_downloads: {
    readonly png: string;
    readonly svg: string;
  };
  readonly review_notice: string | null;
}

const POST_PUBLISH_STORAGE_KEY = "ruido:last-published-artwork";

function persistPublicReceiptToSession(receipt: SubmittedArtworkResult): void {
  if (typeof window === "undefined") return;
  try {
    // Armazena exclusivamente metadados públicos não sensíveis (nunca PIN, hash ou contatos)
    const publicOnly: SubmittedArtworkResult = {
      artwork_id: receipt.artwork_id,
      slug: receipt.slug,
      title: receipt.title,
      qr_code: receipt.qr_code,
      qr_url: receipt.qr_url,
      status: receipt.status,
      participant: {
        vulgo: receipt.participant.vulgo,
        vulgo_slug: receipt.participant.vulgo_slug,
        accent_color: receipt.participant.accent_color,
      },
      qr_downloads: {
        png: receipt.qr_downloads.png,
        svg: receipt.qr_downloads.svg,
      },
      review_notice: receipt.review_notice,
    };
    window.sessionStorage.setItem(
      POST_PUBLISH_STORAGE_KEY,
      JSON.stringify(publicOnly)
    );
  } catch {
    // Ignora quota/privacidade do sessionStorage
  }
}

function clearPublicReceiptFromSession(): void {
  if (typeof window === "undefined") return;
  try {
    window.sessionStorage.removeItem(POST_PUBLISH_STORAGE_KEY);
  } catch {
    // Ignora indisponibilidade de sessionStorage
  }
}

function readPublicReceiptRawFromSession(): string | null {
  if (typeof window === "undefined") return null;
  try {
    return window.sessionStorage.getItem(POST_PUBLISH_STORAGE_KEY);
  } catch {
    return null;
  }
}

function subscribeNoop(): () => void {
  return () => {};
}

function parseSessionReceiptForSlug(
  raw: string | null,
  expectedSlug: string | null
): SubmittedArtworkResult | null {
  if (!raw || !expectedSlug) return null;
  try {
    const parsed = JSON.parse(raw) as Partial<SubmittedArtworkResult> | null;
    if (
      !parsed ||
      typeof parsed.artwork_id !== "string" ||
      typeof parsed.slug !== "string" ||
      parsed.slug !== expectedSlug ||
      typeof parsed.qr_code !== "string" ||
      typeof parsed.qr_url !== "string" ||
      !parsed.participant ||
      !parsed.qr_downloads
    ) {
      return null;
    }
    return parsed as SubmittedArtworkResult;
  } catch {
    return null;
  }
}

const PIN_ALPHABET = "23456789ABCDEFGHJKLMNPQRSTUVWXYZabcdefghjkmnpqrstuvwxyz";

const ALLOWED_IMAGE_MIMES = new Set<string>(V4_MEDIA_LIMITS.allowedImageMimeTypes);
const ALLOWED_AUDIO_MIMES = new Set<string>(V4_MEDIA_LIMITS.allowedAudioMimeTypes);

function formatFileSizeMb(bytes: number): string {
  return (bytes / (1024 * 1024)).toFixed(1).replace(".", ",");
}

function getLowerExtension(filename: string): string {
  const idx = filename.lastIndexOf(".");
  return idx >= 0 ? filename.slice(idx).toLowerCase() : "";
}

function resolveDeclaredImageMime(file: File): string | null {
  const rawMime = file.type.trim().toLowerCase().split(";")[0]?.trim() ?? "";
  const mime = rawMime === "image/jpg" ? "image/jpeg" : rawMime;
  if (ALLOWED_IMAGE_MIMES.has(mime)) return mime;

  const ext = getLowerExtension(file.name);
  if (ext === ".jpg" || ext === ".jpeg") return "image/jpeg";
  if (ext === ".png") return "image/png";
  if (ext === ".webp") return "image/webp";
  return null;
}

function validateSelectedImageFile(file: File): string | null {
  const mime = file.type.trim().toLowerCase();
  const ext = getLowerExtension(file.name);
  const maxMb = Math.round(V4_MEDIA_LIMITS.maxImageSizeBytes / (1024 * 1024));

  if (
    mime === "image/heic" ||
    mime === "image/heif" ||
    ext === ".heic" ||
    ext === ".heif"
  ) {
    return `A imagem "${file.name}" está em formato HEIC/HEIF (padrão de câmera do iPhone). Salve ou exporte como JPEG, PNG ou WebP antes de enviar.`;
  }

  if (!resolveDeclaredImageMime(file)) {
    return `Formato não suportado em "${file.name}". Envie apenas imagens JPEG/JPG, PNG ou WebP.`;
  }

  if (file.size > V4_MEDIA_LIMITS.maxImageSizeBytes) {
    return `A imagem "${file.name}" tem ${formatFileSizeMb(file.size)} MB e ultrapassa o limite máximo de ${maxMb} MB por foto. Exporte como JPEG/WebP ou reduza a resolução antes de enviar.`;
  }

  if (file.size === 0) {
    return `O arquivo "${file.name}" está vazio. Escolha outra imagem.`;
  }

  return null;
}

function resolveDeclaredAudioMime(file: File): string | null {
  const mime = file.type.trim().toLowerCase().split(";")[0]?.trim() ?? "";
  const ext = getLowerExtension(file.name);
  const extAllowed = (
    V4_MEDIA_LIMITS.allowedAudioExtensions as readonly string[]
  ).includes(ext);

  if (mime === "application/octet-stream") {
    return extAllowed ? "application/octet-stream" : null;
  }

  if (mime && ALLOWED_AUDIO_MIMES.has(mime)) {
    return mime;
  }

  if (ext === ".mp3") return "audio/mpeg";
  if (ext === ".wav") return "audio/wav";
  if (ext === ".ogg") return "audio/ogg";
  if (ext === ".m4a") return "audio/mp4";
  return null;
}

function validateSelectedAudioFile(file: File): string | null {
  if (!resolveDeclaredAudioMime(file)) {
    return `Formato de áudio não suportado em "${file.name}". Use MP3, WAV, OGG ou M4A.`;
  }

  if (file.size > V4_MEDIA_LIMITS.maxAudioSizeBytes) {
    const maxMb = Math.round(
      V4_MEDIA_LIMITS.maxAudioSizeBytes / (1024 * 1024)
    );
    return `O áudio "${file.name}" tem ${formatFileSizeMb(file.size)} MB e ultrapassa o limite máximo de ${maxMb} MB.`;
  }

  if (file.size === 0) {
    return `O arquivo de áudio "${file.name}" está vazio.`;
  }

  return null;
}

function generateBrowserPin(length = 8): string {
  const bytes = new Uint8Array(length * 2);
  crypto.getRandomValues(bytes);
  const chars: string[] = [];
  const maxValid = Math.floor(256 / PIN_ALPHABET.length) * PIN_ALPHABET.length;
  for (let i = 0; i < bytes.length && chars.length < length; i++) {
    if (bytes[i] < maxValid) {
      chars.push(PIN_ALPHABET[bytes[i] % PIN_ALPHABET.length]);
    }
  }
  while (chars.length < length) {
    chars.push(PIN_ALPHABET[Math.floor(Math.random() * PIN_ALPHABET.length)]);
  }
  return chars.join("");
}

export function SendArtworkForm({
  neighborhoods,
  municipalCities = [],
  qrTemplates = [],
  storageSource,
  initialSubmitted = null,
  initialSubmittedSlug = null,
}: SendArtworkFormProps) {
  const [vulgo, setVulgo] = React.useState("");
  const [vulgoCheck, setVulgoCheck] = React.useState<VulgoCheckState | null>(
    null
  );
  const [checkingVulgo, setCheckingVulgo] = React.useState(false);

  const [pin, setPin] = React.useState("");
  const [showPin, setShowPin] = React.useState(false);
  const [pinCopied, setPinCopied] = React.useState(false);
  const [accentColor, setAccentColor] = React.useState<string>(
    DEFAULT_VULGO_COLOR
  );
  const userPickedColorRef = React.useRef(false);
  const [savingColor, setSavingColor] = React.useState(false);
  const [colorNotice, setColorNotice] = React.useState<string | null>(null);

  const [selectedState, setSelectedState] = React.useState("");
  const [selectedCitySlug, setSelectedCitySlug] = React.useState("");
  const [selectedNeighborhoodId, setSelectedNeighborhoodId] =
    React.useState("");

  const [title, setTitle] = React.useState("");
  const [description, setDescription] = React.useState("");
  const [materials, setMaterials] = React.useState("");
  const [techTechnique, setTechTechnique] = React.useState("");
  const [techDimensions, setTechDimensions] = React.useState("");
  const [techYear, setTechYear] = React.useState("");
  const [techSupport, setTechSupport] = React.useState("");
  const [audioTitle, setAudioTitle] = React.useState("");
  const [contactValue, setContactValue] = React.useState("");

  const [images, setImages] = React.useState<File[]>([]);
  const [audioFile, setAudioFile] = React.useState<File | null>(null);

  const [submitting, setSubmitting] = React.useState(false);
  const [stepMessage, setStepMessage] = React.useState<string | null>(null);
  const [errorMessage, setErrorMessage] = React.useState<string | null>(null);
  const [submitted, setSubmitted] =
    React.useState<SubmittedArtworkResult | null>(initialSubmitted);
  const [resetDismissedSession, setResetDismissedSession] =
    React.useState(false);
  const resultSectionRef = React.useRef<HTMLElement | null>(null);

  const sessionReceiptRaw = React.useSyncExternalStore(
    subscribeNoop,
    readPublicReceiptRawFromSession,
    () => null
  );

  const recoveredSessionReceipt = React.useMemo(() => {
    if (resetDismissedSession) return null;
    const slugFromQuery =
      initialSubmittedSlug ??
      (typeof window !== "undefined"
        ? new URLSearchParams(window.location.search).get("publicada")
        : null);
    return parseSessionReceiptForSlug(sessionReceiptRaw, slugFromQuery);
  }, [initialSubmittedSlug, resetDismissedSession, sessionReceiptRaw]);

  const activeSubmitted = submitted ?? recoveredSessionReceipt;

  // Rola automaticamente para o topo e move foco acessível ao exibir o resultado pós-publicação
  React.useEffect(() => {
    if (!activeSubmitted) return;
    if (typeof window !== "undefined" && typeof window.scrollTo === "function") {
      try {
        window.scrollTo({ top: 0, behavior: "smooth" });
      } catch {
        window.scrollTo(0, 0);
      }
    }
    resultSectionRef.current?.focus({ preventScroll: true });
  }, [activeSubmitted]);

  const handlePublishAnother = () => {
    clearPublicReceiptFromSession();
    setResetDismissedSession(true);
    setSubmitted(null);
    setTitle("");
    setDescription("");
    setMaterials("");
    setTechTechnique("");
    setTechDimensions("");
    setTechYear("");
    setTechSupport("");
    setAudioTitle("");
    setContactValue("");
    setImages([]);
    setAudioFile(null);
    setErrorMessage(null);
    setStepMessage(null);

    if (typeof window !== "undefined") {
      try {
        window.history.replaceState(null, "", "/enviar");
      } catch {
        // Ignora ambientes restritos
      }
      if (typeof window.scrollTo === "function") {
        try {
          window.scrollTo({ top: 0, behavior: "smooth" });
        } catch {
          window.scrollTo(0, 0);
        }
      }
    }
  };

  // Listas em cascata: Estado -> Cidade (com bairros + cidades municipais) -> Bairro
  const states = React.useMemo(() => {
    const set = new Set<string>();
    for (const n of neighborhoods) set.add(n.state_code);
    for (const c of municipalCities) set.add(c.state_code);
    return Array.from(set).sort();
  }, [neighborhoods, municipalCities]);

  const citiesForState = React.useMemo(() => {
    if (!selectedState) return [];
    const map = new Map<string, string>();
    for (const n of neighborhoods) {
      if (n.state_code === selectedState) {
        map.set(n.city_slug, n.city_name);
      }
    }
    for (const c of municipalCities) {
      if (c.state_code === selectedState && !map.has(c.city_slug)) {
        map.set(c.city_slug, c.city_name);
      }
    }
    return Array.from(map.entries())
      .map(([city_slug, city_name]) => ({ city_slug, city_name }))
      .sort((a, b) => a.city_name.localeCompare(b.city_name, "pt-BR"));
  }, [neighborhoods, municipalCities, selectedState]);

  const neighborhoodsForCity = React.useMemo(() => {
    if (!selectedState || !selectedCitySlug) return [];
    return neighborhoods.filter(
      (n) =>
        n.state_code === selectedState &&
        n.city_slug === selectedCitySlug &&
        !isGenericMunicipalNeighborhood({ name: n.name, slug: n.slug })
    );
  }, [neighborhoods, selectedState, selectedCitySlug]);

  const selectedCityObj = React.useMemo(
    () => citiesForState.find((c) => c.city_slug === selectedCitySlug) ?? null,
    [citiesForState, selectedCitySlug]
  );

  const isCityOnlyFallback =
    Boolean(selectedState && selectedCitySlug) &&
    neighborhoodsForCity.length === 0;

  const maxArtworksPerDay =
    vulgoCheck?.max_artworks_per_day ??
    DEFAULT_MAX_ARTWORKS_PER_PARTICIPANT_PER_DAY;
  const artworksTodayCount = vulgoCheck?.artworks_today_count ?? 0;
  const isDailyLimitReached =
    Boolean(vulgoCheck && !vulgoCheck.available) &&
    artworksTodayCount >= maxArtworksPerDay;

  const handleCheckVulgo = async () => {
    const trimmed = vulgo.trim();
    if (trimmed.length < 2) {
      setVulgoCheck(null);
      return;
    }

    setCheckingVulgo(true);
    setErrorMessage(null);
    try {
      const res = await fetch(
        `/api/participants/check?vulgo=${encodeURIComponent(trimmed)}`,
        { cache: "no-store" }
      );
      const data = await res.json();
      if (!res.ok) {
        setVulgoCheck(null);
        setErrorMessage(data.message ?? "Vulgo inválido.");
        return;
      }
      setVulgoCheck(data as VulgoCheckState);
      if (data.suggested_accent_color && (!userPickedColorRef.current || !data.available)) {
        setAccentColor(
          resolveSafeVulgoColor(data.suggested_accent_color, data.vulgo_slug)
        );
      }
    } catch {
      setErrorMessage("Não foi possível verificar o vulgo no momento.");
    } finally {
      setCheckingVulgo(false);
    }
  };

  const handleGeneratePin = () => {
    const generated = generateBrowserPin(8);
    setPin(generated);
    setShowPin(true);
    setPinCopied(false);
  };

  const handleCopyPin = async () => {
    if (!pin || typeof navigator === "undefined" || !navigator.clipboard) return;
    await navigator.clipboard.writeText(pin).catch(() => {});
    setPinCopied(true);
    window.setTimeout(() => setPinCopied(false), 2000);
  };

  const handleSaveExistingColor = async () => {
    setColorNotice(null);
    setErrorMessage(null);
    if (!vulgo.trim() || !pin.trim()) {
      setErrorMessage("Informe seu vulgo e PIN para salvar a nova cor.");
      return;
    }
    setSavingColor(true);
    try {
      const res = await fetch("/api/participants/color", {
        method: "PATCH",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          vulgo: vulgo.trim(),
          pin,
          accent_color: accentColor,
        }),
      });
      const data = (await res.json().catch(() => ({}))) as {
        ok?: boolean;
        message?: string;
      };
      if (!res.ok) {
        throw new Error(data.message ?? "Não foi possível atualizar a cor.");
      }
      setColorNotice("Cor do vulgo atualizada.");
    } catch (err) {
      setErrorMessage(
        err instanceof Error ? err.message : "Erro ao atualizar cor."
      );
    } finally {
      setSavingColor(false);
    }
  };

  const handleImagesSelected = (event: React.ChangeEvent<HTMLInputElement>) => {
    const list = Array.from(event.target.files ?? []);
    event.target.value = "";
    if (list.length === 0) return;

    const validFiles: File[] = [];
    const errors: string[] = [];

    for (const file of list) {
      const validationError = validateSelectedImageFile(file);
      if (validationError) {
        errors.push(validationError);
      } else {
        validFiles.push(file);
      }
    }

    if (validFiles.length > 0) {
      const remainingSlots = Math.max(0, V4_MEDIA_LIMITS.maxImages - images.length);
      if (validFiles.length > remainingSlots) {
        errors.push("Você pode enviar no máximo 3 imagens por obra.");
      }
      const nextImages = [...images, ...validFiles.slice(0, remainingSlots)];
      setImages(nextImages);
    }

    if (errors.length > 0) {
      setErrorMessage(errors[0]);
    } else {
      setErrorMessage(null);
    }
  };

  const handleRemoveImage = (index: number) => {
    setImages((prev) => prev.filter((_, idx) => idx !== index));
  };

  const handleAudioSelected = (event: React.ChangeEvent<HTMLInputElement>) => {
    const file = event.target.files?.[0] ?? null;
    event.target.value = "";
    if (!file) return;

    const validationError = validateSelectedAudioFile(file);
    if (validationError) {
      setErrorMessage(validationError);
      return;
    }

    setAudioFile(file);
    setErrorMessage(null);
  };

  const handleRemoveAudio = () => {
    setAudioFile(null);
    setAudioTitle("");
  };

  const handleSubmit = async (event: React.FormEvent) => {
    event.preventDefault();
    setErrorMessage(null);
    setStepMessage(null);

    if (images.length < 1 || images.length > 3) {
      setErrorMessage("Envie entre 1 e 3 imagens (JPEG/JPG, PNG ou WebP até 20 MB).");
      return;
    }

    if (!selectedState || !selectedCitySlug) {
      setErrorMessage("Selecione Estado e Cidade de origem da obra.");
      return;
    }

    if (!isCityOnlyFallback && !selectedNeighborhoodId) {
      setErrorMessage("Selecione o Bairro de origem da obra.");
      return;
    }

    const isNewParticipant = vulgoCheck ? vulgoCheck.available : true;

    setSubmitting(true);
    try {
      // ETAPA 0 — Otimização segura no client (redimensiona até 2560px quando necessário) antes do Signed Upload URL
      setStepMessage("Preparando e otimizando imagens para envio...");
      const preparedImages = await Promise.all(
        images.map((file) => optimizeImageForUpload(file))
      );

      // ETAPA 1 — Solicitar autorização temporária de upload para quarentena privada
      setStepMessage("1/3 · Validando vulgo, PIN e autorizando quarentena...");
      const declaredFiles = [
        ...preparedImages.map((file, idx) => ({
          slot: "image" as const,
          position: idx as 0 | 1 | 2,
          mime_type: resolveDeclaredImageMime(file) ?? "image/jpeg",
          size_bytes: file.size,
          filename: file.name,
        })),
        ...(audioFile
          ? [
              {
                slot: "audio" as const,
                mime_type: resolveDeclaredAudioMime(audioFile) ?? "audio/mpeg",
                size_bytes: audioFile.size,
                filename: audioFile.name,
              },
            ]
          : []),
      ];

      const authRes = await fetch("/api/uploads/authorize", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          vulgo: vulgo.trim(),
          pin,
          is_new_participant: isNewParticipant,
          files: declaredFiles,
        }),
      });

      const authData = await authRes.json();
      if (!authRes.ok) {
        if (
          authRes.status === 429 &&
          authData.code === DAILY_ARTWORK_LIMIT_REACHED_CODE
        ) {
          const limit =
            typeof authData.limit === "number"
              ? authData.limit
              : DEFAULT_MAX_ARTWORKS_PER_PARTICIPANT_PER_DAY;
          setVulgoCheck((prev) =>
            prev
              ? {
                  ...prev,
                  available: false,
                  artworks_today_count: limit,
                  max_artworks_per_day: limit,
                }
              : prev
          );
          throw new Error(
            authData.message ??
              authData.error ??
              buildDailyArtworkLimitMessage(limit)
          );
        }
        throw new Error(
          authData.message ?? authData.error ?? "Não foi possível autorizar o envio."
        );
      }

      // ETAPA 1B — Enviar arquivos binários para a quarentena privada via URL assinada
      setStepMessage("2/3 · Enviando arquivos para quarentena segura...");
      const uploads = authData.uploads as Array<{
        slot: "image" | "audio";
        position?: 0 | 1 | 2;
        signed_url: string;
        mime_type: string;
      }>;

      for (const target of uploads) {
        const fileObj =
          target.slot === "image"
            ? preparedImages[target.position ?? 0]
            : audioFile;
        if (!fileObj) {
          throw new Error("Arquivo ausente para envio à quarentena.");
        }

        const safeContentType = normalizeQuarantineContentType({
          file: fileObj,
          declaredMime: target.mime_type,
          slot: target.slot,
        });

        await uploadFileToQuarantineSignedUrl({
          signedUrl: target.signed_url,
          file: fileObj,
          contentType: safeContentType,
        });
      }

      // ETAPA 2 — Vistoria binária, reprocessamento sharp (strip EXIF/GPS) e publicação transacional
      setStepMessage(
        "3/3 · Validando arquivos, removendo metadados de localização e gerando o QR Code..."
      );
      const technicalSheetPayload: Record<string, string> = {};
      if (techTechnique.trim()) technicalSheetPayload.technique = techTechnique.trim();
      if (techDimensions.trim()) technicalSheetPayload.dimensions = techDimensions.trim();
      if (techYear.trim()) technicalSheetPayload.year = techYear.trim();
      if (techSupport.trim()) technicalSheetPayload.support = techSupport.trim();

      const createRes = await fetch("/api/artworks", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          upload_session_id: authData.upload_session_id,
          vulgo: vulgo.trim(),
          pin,
          is_new_participant: isNewParticipant,
          accent_color: accentColor,
          neighborhood_id: isCityOnlyFallback
            ? undefined
            : selectedNeighborhoodId,
          municipality_fallback: isCityOnlyFallback
            ? {
                state_code: selectedState,
                city_slug: selectedCitySlug,
                city_name: selectedCityObj?.city_name ?? selectedCitySlug,
              }
            : undefined,
          title: title.trim(),
          description: description.trim(),
          materials: materials.trim() || undefined,
          technical_sheet:
            Object.keys(technicalSheetPayload).length > 0
              ? technicalSheetPayload
              : undefined,
          audio_title: audioTitle.trim() || undefined,
          contact_value: contactValue.trim() || undefined,
        }),
      });

      const createData = await createRes.json();
      if (!createRes.ok) {
        if (
          createRes.status === 429 &&
          createData.code === DAILY_ARTWORK_LIMIT_REACHED_CODE
        ) {
          const limit =
            typeof createData.limit === "number"
              ? createData.limit
              : DEFAULT_MAX_ARTWORKS_PER_PARTICIPANT_PER_DAY;
          setVulgoCheck((prev) =>
            prev
              ? {
                  ...prev,
                  available: false,
                  artworks_today_count: limit,
                  max_artworks_per_day: limit,
                }
              : prev
          );
          throw new Error(
            createData.message ??
              createData.error ??
              buildDailyArtworkLimitMessage(limit)
          );
        }
        throw new Error(
          createData.message ?? createData.error ?? "Falha ao finalizar publicação."
        );
      }

      const receipt: SubmittedArtworkResult = {
        ...(createData as SubmittedArtworkResult),
        title: title.trim() || (createData as SubmittedArtworkResult).slug,
      };
      persistPublicReceiptToSession(receipt);
      setResetDismissedSession(false);
      if (typeof window !== "undefined") {
        try {
          window.history.replaceState(
            null,
            "",
            `/enviar?publicada=${encodeURIComponent(receipt.slug)}`
          );
        } catch {
          // Ignora ambientes onde replaceState não está disponível
        }
      }
      setSubmitted(receipt);
      setStepMessage(null);
    } catch (err) {
      setStepMessage(null);
      setErrorMessage(
        err instanceof Error ? err.message : "Erro inesperado ao enviar obra."
      );
    } finally {
      setSubmitting(false);
    }
  };

  if (activeSubmitted) {
    const resolvedTitle =
      activeSubmitted.title?.trim() || title.trim() || activeSubmitted.slug;

    return (
      <section
        ref={resultSectionRef}
        tabIndex={-1}
        aria-label="Resultado da publicação da obra"
        data-testid="post-publish-result"
        className="mx-auto mb-6 max-w-5xl rounded-2xl border border-white/15 bg-[#111113] p-6 sm:p-8 space-y-6 focus:outline-none"
      >
        <div className="flex flex-col gap-4 border-b border-white/[0.08] pb-5 sm:flex-row sm:items-start sm:justify-between">
          <div className="flex items-start gap-3">
            <CheckCircle2
              className="mt-0.5 size-6 shrink-0 text-[#4ADE80]"
              aria-hidden="true"
            />
            <div className="space-y-1">
              <p className="font-mono text-[11px] tracking-[0.16em] text-[#4ADE80] uppercase">
                {activeSubmitted.status === "published"
                  ? "Obra publicada com QR Code permanente"
                  : "Obra recebida — em revisão"}
              </p>
              <h2 className="font-serif text-3xl text-[#F5F5F7]">
                QR Code pronto para circular
              </h2>
              <p className="font-mono text-xs text-[#8E8E93]">
                {resolvedTitle} · {activeSubmitted.participant.vulgo}
              </p>
            </div>
          </div>

          <button
            type="button"
            onClick={handlePublishAnother}
            className="inline-flex shrink-0 items-center justify-center gap-1.5 border border-white/15 bg-[#09090B] px-3.5 py-2 font-mono text-[11px] tracking-[0.12em] text-[#F5F5F7] uppercase transition-colors hover:border-[#6FA3B8] hover:text-[#94C5D8] cursor-pointer"
          >
            <Plus className="size-3.5" aria-hidden="true" />
            <span>Publicar outra obra</span>
          </button>
        </div>

        {activeSubmitted.review_notice ? (
          <div className="rounded-xl border border-[#D0BD65]/40 bg-[#D0BD65]/10 p-4 text-xs leading-relaxed text-[#F5F5F7]">
            {activeSubmitted.review_notice}
          </div>
        ) : null}

        {/* Bloco único horizontal (carrossel/snap): Slide 1 = QR Code puro; Slides seguintes = Artes prontas */}
        <ArtworkQrKitSection
          artworkId={activeSubmitted.artwork_id}
          artworkSlug={activeSubmitted.slug}
          artworkTitle={resolvedTitle}
          qrUrl={activeSubmitted.qr_url}
          templates={qrTemplates}
          forceLiveFetch
          layout="carousel"
          pureQrSlide={
            <article
              data-testid="pure-qr-panel"
              className="flex w-[86%] max-w-[340px] shrink-0 snap-center flex-col items-center justify-between gap-4 border border-white/15 bg-[#09090B] p-5 sm:w-[340px] sm:snap-start sm:p-6"
            >
              <div className="flex w-full flex-col items-center gap-4">
                <p className="self-start font-mono text-[10px] tracking-[0.16em] text-[#6FA3B8] uppercase">
                  1 · QR Code puro (permanente)
                </p>
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img
                  src={activeSubmitted.qr_downloads.svg}
                  alt={`QR Code permanente ${activeSubmitted.qr_code}`}
                  className="size-48 rounded-lg bg-white p-2"
                />
                <p className="font-mono text-xs text-[#8E8E93] break-all text-center">
                  {activeSubmitted.qr_url}
                </p>
              </div>

              <div className="flex w-full flex-wrap justify-center gap-2.5">
                <a
                  href={activeSubmitted.qr_downloads.png}
                  download
                  className="inline-flex flex-1 items-center justify-center gap-2 rounded-lg bg-white px-3.5 py-2 font-mono text-xs font-medium text-[#09090B] uppercase"
                >
                  <Download className="size-3.5" aria-hidden="true" />
                  <span>Baixar PNG</span>
                </a>
                <a
                  href={activeSubmitted.qr_downloads.svg}
                  download
                  className="inline-flex flex-1 items-center justify-center gap-2 rounded-lg border border-white/20 bg-[#16161A] px-3.5 py-2 font-mono text-xs text-[#F5F5F7] uppercase hover:border-white"
                >
                  <Download className="size-3.5" aria-hidden="true" />
                  <span>Baixar SVG</span>
                </a>
              </div>
            </article>
          }
        />

        <div className="flex flex-wrap items-center justify-between gap-3 border-t border-white/[0.08] pt-4 text-xs">
          <Link
            href={`/vulgo/${activeSubmitted.participant.vulgo_slug}`}
            className="font-mono text-[#8E8E93] hover:text-[#F5F5F7]"
          >
            Ver perfil de {activeSubmitted.participant.vulgo} →
          </Link>
          {activeSubmitted.status === "published" ? (
            <Link
              href={`/obra/${activeSubmitted.slug}`}
              className="font-mono text-[#F5F5F7] underline underline-offset-4 hover:text-[#94C5D8]"
            >
              Abrir página da obra →
            </Link>
          ) : null}
        </div>
      </section>
    );
  }

  return (
    <div className="space-y-8">
      <header
        data-testid="send-artwork-intro-header"
        className="mx-auto max-w-2xl space-y-2"
      >
        <p className="font-mono text-[11px] tracking-[0.18em] text-[#8E8E93] uppercase">
          Publicação Direta · Sem Cadastro Tradicional
        </p>
        <h1 className="font-serif text-4xl tracking-tight text-[#F5F5F7] sm:text-5xl">
          Colocar obra em circulação
        </h1>
        <p className="text-sm leading-relaxed text-[#8E8E93] sm:text-base">
          Escolha seu vulgo e PIN, informe o território de origem, envie de 1 a
          3 imagens (mais áudio opcional) e baixe imediatamente o QR Code
          permanente da sua obra.
        </p>
      </header>

      <form
        onSubmit={handleSubmit}
        className="mx-auto max-w-2xl space-y-6 rounded-2xl border border-white/[0.08] bg-[#111113] p-5 sm:p-8"
      >
      {storageSource === "preview" ? (
        <div
          role="note"
          className="rounded-xl border border-[#D0BD65]/35 bg-[#D0BD65]/10 px-4 py-3 font-mono text-[11px] leading-relaxed text-[#F5F5F7]"
        >
          Ambiente local sem credenciais Supabase em <code>.env.local</code>: a
          verificação de vulgo e os territórios rodam em prévia, e o envio final
          permanece bloqueado com segurança (HTTP 503) até a configuração do
          Supabase.
        </div>
      ) : null}

      {/* 1. Identidade por Vulgo e PIN */}
      <fieldset className="space-y-4 border-b border-white/[0.08] pb-6">
        <legend className="font-mono text-[11px] tracking-[0.16em] text-[#8E8E93] uppercase">
          01 · Identidade: Vulgo e PIN
        </legend>

        <div className="space-y-2">
          <label
            htmlFor="send-vulgo"
            className="block text-xs font-medium text-[#F5F5F7]"
          >
            Seu vulgo artístico *
          </label>
          <div className="flex gap-2">
            <input
              id="send-vulgo"
              type="text"
              required
              minLength={2}
              maxLength={40}
              value={vulgo}
              onChange={(e) => {
                setVulgo(e.target.value);
                setVulgoCheck(null);
              }}
              onBlur={() => void handleCheckVulgo()}
              placeholder="Ex.: Sombra, Kroma, Vento Norte"
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3.5 py-2.5 text-sm text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
            />
            <button
              type="button"
              onClick={() => void handleCheckVulgo()}
              disabled={checkingVulgo || vulgo.trim().length < 2}
              className="shrink-0 rounded-lg border border-white/15 bg-[#16161A] px-3.5 py-2.5 font-mono text-xs text-[#F5F5F7] uppercase hover:border-white/40 disabled:opacity-50 cursor-pointer"
            >
              {checkingVulgo ? "..." : "Verificar"}
            </button>
          </div>

          <p className="text-[11px] text-[#8E8E93]">
            Aceita tanto novos vulgos quanto vulgos já existentes — se já
            publicou antes, informe o mesmo vulgo e o seu PIN.
          </p>

          {vulgoCheck ? (
            <div className="space-y-2">
              <div className="flex flex-wrap items-center justify-between gap-2 font-mono text-[11px] text-[#8E8E93]">
                <p>
                  Identificador:{" "}
                  <strong className="text-[#F5F5F7]">
                    @{vulgoCheck.vulgo_slug}
                  </strong>{" "}
                  —{" "}
                  {vulgoCheck.restricted ? (
                    <span className="text-[#FB7185]">
                      vulgo restrito pela moderação
                    </span>
                  ) : vulgoCheck.available ? (
                    <span className="text-[#4ADE80]">
                      disponível (criará um novo vulgo protegido por PIN)
                    </span>
                  ) : (
                    <span className="text-[#D0BD65]">
                      vulgo já existente (informe o seu PIN para publicar)
                    </span>
                  )}
                </p>

                {!vulgoCheck.available ? (
                  <span
                    data-testid="artist-daily-limit"
                    className={
                      isDailyLimitReached
                        ? "rounded-sm border border-red-500/50 bg-red-500/10 px-2 py-0.5 font-mono text-[11px] text-red-400 tabular-nums"
                        : "rounded-sm border border-white/15 bg-[#09090B] px-2 py-0.5 font-mono text-[11px] text-[#f4f1ea]/80 tabular-nums"
                    }
                  >
                    {artworksTodayCount}/{maxArtworksPerDay} obras hoje
                  </span>
                ) : null}
              </div>

              {isDailyLimitReached ? (
                <p
                  role="alert"
                  className="rounded-lg border border-red-500/40 bg-red-500/10 px-3.5 py-2.5 font-mono text-[11px] leading-relaxed text-[#f4f1ea]"
                >
                  {buildDailyArtworkLimitMessage(maxArtworksPerDay)}
                </p>
              ) : null}
            </div>
          ) : null}
        </div>

        <div className="space-y-2">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <label
              htmlFor="send-pin"
              className="inline-flex items-center gap-1.5 text-xs font-medium text-[#F5F5F7]"
            >
              <KeyRound className="size-3.5 text-[#8E8E93]" aria-hidden="true" />
              <span>
                {vulgoCheck && !vulgoCheck.available
                  ? "PIN do seu vulgo *"
                  : "Defina ou gere um PIN (4 a 12 caracteres, letras e números) *"}
              </span>
            </label>

            <div className="flex items-center gap-2">
              {!vulgoCheck || vulgoCheck.available ? (
                <button
                  type="button"
                  onClick={handleGeneratePin}
                  className="inline-flex items-center gap-1.5 rounded border border-white/15 bg-[#16161A] px-2.5 py-1 font-mono text-[10px] text-[#F5F5F7] uppercase hover:border-white/40 cursor-pointer"
                >
                  <RefreshCw className="size-3" aria-hidden="true" />
                  <span>Gerar PIN forte</span>
                </button>
              ) : null}
              {pin ? (
                <button
                  type="button"
                  onClick={() => void handleCopyPin()}
                  className="inline-flex items-center gap-1 rounded border border-white/15 bg-[#16161A] px-2.5 py-1 font-mono text-[10px] text-[#F5F5F7] hover:border-white/40 cursor-pointer"
                >
                  <Copy className="size-3" aria-hidden="true" />
                  <span>{pinCopied ? "PIN copiado" : "Copiar PIN"}</span>
                </button>
              ) : null}
            </div>
          </div>

          <div className="relative">
            <input
              id="send-pin"
              type={showPin ? "text" : "password"}
              autoComplete="off"
              required
              minLength={4}
              maxLength={12}
              value={pin}
              onChange={(e) => setPin(e.target.value)}
              placeholder="4 a 12 caracteres (letras e números, sem espaços)"
              className="w-full rounded-lg border border-white/15 bg-[#09090B] py-2.5 pr-24 pl-3.5 font-mono text-sm text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
            />
            <button
              type="button"
              onClick={() => setShowPin((prev) => !prev)}
              aria-pressed={showPin}
              className="absolute top-1/2 right-2.5 inline-flex -translate-y-1/2 items-center gap-1 rounded px-2 py-1 font-mono text-[10px] text-[#8E8E93] uppercase hover:text-[#F5F5F7] cursor-pointer"
            >
              {showPin ? (
                <>
                  <EyeOff className="size-3.5" aria-hidden="true" />
                  <span>Ocultar</span>
                </>
              ) : (
                <>
                  <Eye className="size-3.5" aria-hidden="true" />
                  <span>Mostrar</span>
                </>
              )}
            </button>
          </div>
          <p className="text-[11px] leading-relaxed text-[#8E8E93]">
            Anote ou copie seu PIN antes de enviar — por segurança, ele é
            protegido de forma irreversível e não pode ser consultado depois. Em
            caso de perda, você pode solicitar a redefinição à equipe do RUÍDO
            usando o contato privado informado abaixo.
          </p>
        </div>

        {/* Seletor de cor de identidade do vulgo (criação ou atualização com vulgo + PIN) */}
        <div className="space-y-2.5 pt-1">
          <VulgoColorPicker
            value={accentColor}
            onChange={(hex) => {
              userPickedColorRef.current = true;
              setAccentColor(hex);
              setColorNotice(null);
            }}
            label={
              vulgoCheck && !vulgoCheck.available
                ? "Cor do seu vulgo (para trocar, selecione e clique em Salvar cor)"
                : "Cor de identidade do vulgo *"
            }
            disabled={submitting || savingColor}
          />
          {vulgoCheck && !vulgoCheck.available ? (
            <div className="flex flex-wrap items-center gap-3">
              <button
                type="button"
                disabled={savingColor || !pin}
                onClick={() => void handleSaveExistingColor()}
                className="rounded border border-white/20 bg-[#16161A] px-3 py-1.5 font-mono text-[10px] tracking-[0.12em] text-[#F5F5F7] uppercase transition hover:border-white disabled:opacity-45 cursor-pointer"
              >
                {savingColor ? "Salvando cor..." : "Salvar nova cor com PIN"}
              </button>
              {colorNotice ? (
                <span
                  role="status"
                  className="font-mono text-[11px] text-emerald-300"
                >
                  {colorNotice}
                </span>
              ) : null}
            </div>
          ) : null}
        </div>
      </fieldset>

      {/* 2. Território de origem: Estado -> Cidade -> Bairro */}
      <fieldset className="space-y-4 border-b border-white/[0.08] pb-6">
        <legend className="font-mono text-[11px] tracking-[0.16em] text-[#8E8E93] uppercase">
          02 · Território de origem da obra
        </legend>

        <div className="grid gap-3 sm:grid-cols-[110px_1fr_1fr]">
          <label className="space-y-1.5 text-xs">
            <span className="block font-medium text-[#F5F5F7]">Estado *</span>
            <select
              required
              aria-label="Estado da obra"
              value={selectedState}
              onChange={(e) => {
                setSelectedState(e.target.value);
                setSelectedCitySlug("");
                setSelectedNeighborhoodId("");
              }}
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2.5 text-sm text-[#F5F5F7] focus:border-white focus:outline-none"
            >
              <option value="">UF</option>
              {states.map((uf) => (
                <option key={uf} value={uf}>
                  {uf}
                </option>
              ))}
            </select>
          </label>

          <div className="space-y-1.5 text-xs">
            <span className="block font-medium text-[#F5F5F7]">Cidade *</span>
            <CityCombobox
              ariaLabel="Cidade da obra"
              disabled={!selectedState}
              required
              placeholder={
                selectedState ? "Buscar cidade..." : "Escolha o estado primeiro"
              }
              value={selectedCitySlug}
              onChange={(nextSlug) => {
                setSelectedCitySlug(nextSlug);
                setSelectedNeighborhoodId("");
              }}
              options={citiesForState.map((c) => ({
                value: c.city_slug,
                label: c.city_name,
              }))}
            />
          </div>

          <label className="space-y-1.5 text-xs">
            <span className="block font-medium text-[#F5F5F7]">
              {isCityOnlyFallback ? "Bairro (opcional)" : "Bairro *"}
            </span>
            <select
              required={!isCityOnlyFallback}
              aria-label="Bairro da obra"
              disabled={!selectedCitySlug || isCityOnlyFallback}
              value={selectedNeighborhoodId}
              onChange={(e) => setSelectedNeighborhoodId(e.target.value)}
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2.5 text-sm text-[#F5F5F7] disabled:cursor-not-allowed disabled:border-white/10 disabled:text-[#8E8E93] disabled:opacity-70 focus:border-white focus:outline-none"
            >
              <option value="">
                {isCityOnlyFallback
                  ? "Área geral da cidade (automático)"
                  : "Selecione"}
              </option>
              {neighborhoodsForCity.map((nb) => (
                <option key={nb.id} value={nb.id}>
                  {nb.name}
                </option>
              ))}
            </select>
          </label>
        </div>

        {isCityOnlyFallback ? (
          <p className="rounded-lg border border-[#D0BD65]/25 bg-[#D0BD65]/10 px-3.5 py-2.5 text-[11px] leading-relaxed text-[#F5F5F7]/90">
            <strong>{selectedCityObj?.city_name} ({selectedState})</strong> opera
            em cobertura municipal — não é necessário escolher bairro. Sua obra
            será publicada vinculada à cidade e participará normalmente do
            DOMÍNIO municipal.
          </p>
        ) : null}
      </fieldset>

      {/* 3. Obra, Imagens (1..3) e Áudio opcional */}
      <fieldset className="space-y-4">
        <legend className="font-mono text-[11px] tracking-[0.16em] text-[#8E8E93] uppercase">
          03 · Obra, Imagens e Áudio
        </legend>

        <label className="block space-y-1.5 text-xs">
          <span className="font-medium text-[#F5F5F7]">Título da obra *</span>
          <input
            type="text"
            required
            minLength={2}
            maxLength={140}
            value={title}
            onChange={(e) => setTitle(e.target.value)}
            placeholder="Nome da obra ou série"
            className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3.5 py-2.5 text-sm text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
          />
        </label>

        <label className="block space-y-1.5 text-xs">
          <span className="font-medium text-[#F5F5F7]">Descrição</span>
          <textarea
            rows={4}
            maxLength={4000}
            value={description}
            onChange={(e) => setDescription(e.target.value)}
            placeholder="Contexto, suporte, processo ou observações sobre a obra..."
            className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3.5 py-2.5 text-sm text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
          />
        </label>

        {/* Ficha técnica opcional (v4.6 — Seção 9.5) */}
        <details className="rounded-xl border border-white/10 bg-[#09090B]/60 p-4">
          <summary className="cursor-pointer font-mono text-[11px] tracking-[0.14em] text-[#F5F5F7]/80 uppercase select-none">
            Ficha técnica (opcional)
          </summary>
          <div className="mt-4 space-y-3">
            <label className="block space-y-1.5 text-xs">
              <span className="font-medium text-[#F5F5F7]">
                Materiais utilizados
              </span>
              <input
                type="text"
                maxLength={500}
                value={materials}
                onChange={(e) => setMaterials(e.target.value)}
                placeholder="Ex.: tinta acrílica, spray, papel algodão 300g"
                className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3.5 py-2 text-sm text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
              />
            </label>

            <div className="grid gap-3 sm:grid-cols-2">
              <label className="block space-y-1.5 text-xs">
                <span className="font-medium text-[#F5F5F7]">Técnica</span>
                <input
                  type="text"
                  maxLength={120}
                  value={techTechnique}
                  onChange={(e) => setTechTechnique(e.target.value)}
                  placeholder="Ex.: serigrafia, lambe-lambe, fotografia"
                  className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3.5 py-2 text-sm text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
                />
              </label>

              <label className="block space-y-1.5 text-xs">
                <span className="font-medium text-[#F5F5F7]">Dimensões</span>
                <input
                  type="text"
                  maxLength={80}
                  value={techDimensions}
                  onChange={(e) => setTechDimensions(e.target.value)}
                  placeholder="Ex.: 42 × 59 cm"
                  className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3.5 py-2 text-sm text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
                />
              </label>

              <label className="block space-y-1.5 text-xs">
                <span className="font-medium text-[#F5F5F7]">Suporte</span>
                <input
                  type="text"
                  maxLength={120}
                  value={techSupport}
                  onChange={(e) => setTechSupport(e.target.value)}
                  placeholder="Ex.: parede, tela, papel kraft, digital"
                  className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3.5 py-2 text-sm text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
                />
              </label>

              <label className="block space-y-1.5 text-xs">
                <span className="font-medium text-[#F5F5F7]">Ano</span>
                <input
                  type="text"
                  maxLength={16}
                  value={techYear}
                  onChange={(e) => setTechYear(e.target.value)}
                  placeholder="Ex.: 2026"
                  className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3.5 py-2 text-sm text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
                />
              </label>
            </div>
          </div>
        </details>

        {/* Imagens (1 a 3) */}
        <div className="space-y-2">
          <div className="space-y-1 text-xs">
            <span className="block font-medium text-[#F5F5F7]">
              Imagens ({images.length}/3) *
            </span>
            <p className="font-mono text-[11px] leading-relaxed text-[#8E8E93]">
              JPEG/JPG, PNG ou WebP · até 20 MB por imagem (otimizada até 2560
              px) · metadados de localização removidos ao enviar
            </p>
          </div>

          <label className="flex cursor-pointer items-center justify-center gap-2 rounded-xl border border-dashed border-white/20 bg-[#09090B] px-4 py-5 text-center text-xs text-[#8E8E93] transition-colors hover:border-white/50 hover:text-[#F5F5F7]">
            <ImagePlus className="size-4 shrink-0" aria-hidden="true" />
            <span>Selecionar imagens (1ª imagem será a capa)</span>
            <input
              type="file"
              aria-label="Selecionar imagens da obra"
              accept="image/jpeg,image/png,image/webp,.jpg,.jpeg,.png,.webp"
              multiple
              disabled={images.length >= 3}
              onChange={handleImagesSelected}
              className="sr-only"
            />
          </label>

          {images.length > 0 ? (
            <ul className="space-y-2">
              {images.map((file, idx) => (
                <li
                  key={`${file.name}-${idx}`}
                  className="flex items-center justify-between gap-2 rounded-lg border border-white/10 bg-[#16161A] px-3 py-2 text-xs"
                >
                  <span className="truncate font-mono text-[#F5F5F7]">
                    {idx === 0 ? "[CAPA] " : `[0${idx + 1}] `}
                    {file.name} ({Math.max(1, Math.round(file.size / 1024))} KB)
                  </span>
                  <button
                    type="button"
                    onClick={() => handleRemoveImage(idx)}
                    aria-label={`Remover imagem ${file.name}`}
                    className="text-[#8E8E93] hover:text-[#FB7185] cursor-pointer"
                  >
                    <Trash2 className="size-3.5" aria-hidden="true" />
                  </button>
                </li>
              ))}
            </ul>
          ) : null}
        </div>

        {/* Áudio opcional (0 ou 1) */}
        <div className="space-y-3">
          <div className="space-y-1 text-xs">
            <span className="inline-flex items-center gap-1.5 font-medium text-[#F5F5F7]">
              <Music className="size-3.5 text-[#8E8E93]" aria-hidden="true" />
              <span>Áudio opcional</span>
            </span>
            <p className="font-mono text-[11px] leading-relaxed text-[#8E8E93]">
              MP3, WAV, OGG ou M4A · até 50 MB · faixa complementar para ouvir
              junto à obra
            </p>
          </div>

          <label className="flex cursor-pointer items-center justify-center gap-2 rounded-xl border border-dashed border-white/20 bg-[#09090B] px-4 py-4 text-center text-xs text-[#8E8E93] transition-colors hover:border-white/50 hover:text-[#F5F5F7]">
            <Music className="size-4 shrink-0" aria-hidden="true" />
            <span>
              {audioFile
                ? "Trocar arquivo de áudio"
                : "Selecionar arquivo de áudio (opcional)"}
            </span>
            <input
              type="file"
              aria-label="Selecionar arquivo de áudio opcional"
              accept="audio/*,.mp3,.wav,.ogg,.m4a"
              onChange={handleAudioSelected}
              className="sr-only"
            />
          </label>

          {audioFile ? (
            <div className="space-y-3">
              <div className="flex items-center justify-between gap-2 rounded-lg border border-white/10 bg-[#16161A] px-3 py-2 text-xs">
                <span className="truncate font-mono text-[#F5F5F7]">
                  [ÁUDIO] {audioFile.name} (
                  {Math.max(1, Math.round(audioFile.size / 1024))} KB)
                </span>
                <button
                  type="button"
                  onClick={handleRemoveAudio}
                  aria-label={`Remover áudio ${audioFile.name}`}
                  className="text-[#8E8E93] hover:text-[#FB7185] cursor-pointer"
                >
                  <Trash2 className="size-3.5" aria-hidden="true" />
                </button>
              </div>

              <label className="block space-y-1.5 text-xs">
                <span className="font-medium text-[#F5F5F7]">
                  Título do áudio (opcional)
                </span>
                <input
                  type="text"
                  maxLength={140}
                  value={audioTitle}
                  onChange={(e) => setAudioTitle(e.target.value)}
                  placeholder="Ex.: Registro de ateliê"
                  className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3.5 py-2.5 text-sm text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
                />
              </label>
            </div>
          ) : null}
        </div>

        {/* Contato privado opcional (usado apenas pela equipe administrativa em caso de recuperação de PIN) */}
        <label className="block space-y-1.5 text-xs">
          <span className="font-medium text-[#F5F5F7]">
            Contato privado opcional (uso exclusivo administrativo)
          </span>
          <input
            type="text"
            maxLength={240}
            value={contactValue}
            onChange={(e) => setContactValue(e.target.value)}
            placeholder="Instagram, e-mail ou contato direto"
            className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3.5 py-2.5 text-sm text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
          />
          <span className="block text-[11px] leading-relaxed text-[#8E8E93]">
            Nunca exibido publicamente. Guardado em separado e visível apenas
            pela equipe administrativa.
          </span>
        </label>
      </fieldset>

      {stepMessage ? (
        <p
          role="status"
          className="rounded-lg border border-white/15 bg-[#16161A] px-4 py-2.5 font-mono text-xs text-[#F5F5F7]"
        >
          {stepMessage}
        </p>
      ) : null}

      {errorMessage ? (
        <p
          role="alert"
          className="rounded-lg border border-[#FB7185]/40 bg-[#FB7185]/10 px-4 py-2.5 font-mono text-xs text-[#F5F5F7]"
        >
          {errorMessage}
        </p>
      ) : null}

      <button
        type="submit"
        disabled={submitting || vulgoCheck?.restricted || isDailyLimitReached}
        className="w-full rounded-xl bg-white px-5 py-3.5 font-mono text-xs font-medium tracking-[0.14em] text-[#09090B] uppercase transition-opacity hover:opacity-90 disabled:opacity-40 cursor-pointer"
      >
        {submitting
          ? "Processando envio..."
          : isDailyLimitReached
            ? "Limite diário de publicações atingido"
            : "Enviar obra e gerar QR Code"}
      </button>
    </form>
    </div>
  );
}
