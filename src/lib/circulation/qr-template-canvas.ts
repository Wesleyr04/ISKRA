import QRCode from "qrcode";

export interface NormalizedQrPlacement {
  /** Fração [0..1) do canto superior esquerdo do QR em relação à largura real do template. */
  readonly qrXRatio: number;
  /** Fração [0..1) do canto superior esquerdo do QR em relação à altura real do template. */
  readonly qrYRatio: number;
  /** Fração (0..1] do lado do quadrado do QR em relação à largura real do template. */
  readonly qrSizeRatio: number;
  /** Quando `true`, gera o QR com margem branca fixa (`margin: 1`); quando `false`, `margin: 0` transparente. */
  readonly qrQuietZone: boolean;
}

export interface QrCanvasPixelRect {
  readonly left: number;
  readonly top: number;
  readonly size: number;
}

export interface CalibratedQrTemplatePreset {
  readonly slug: string;
  readonly label: string;
  readonly qrXRatio: number;
  readonly qrYRatio: number;
  readonly qrSizeRatio: number;
  readonly qrQuietZone: boolean;
}

/**
 * Presets calibrados pixel-a-pixel a partir das dimensões reais (3543×3543px)
 * das molduras internas de `template2` e `lambe1` (sem vazar a borda preta).
 */
export const QR_TEMPLATE_CALIBRATED_PRESETS: Record<
  string,
  CalibratedQrTemplatePreset
> = {
  template2: {
    slug: "template2",
    label: "template2 (moldura 1562×1467)",
    qrXRatio: 0.49,
    qrYRatio: 0.4533,
    qrSizeRatio: 0.3858,
    qrQuietZone: false,
  },
  lambe1: {
    slug: "lambe1",
    label: "lambe1 / template1 (moldura 1336×1244)",
    qrXRatio: 0.337,
    qrYRatio: 0.337,
    qrSizeRatio: 0.3257,
    qrQuietZone: false,
  },
  template1: {
    slug: "lambe1",
    label: "lambe1 / template1 (moldura 1336×1244)",
    qrXRatio: 0.337,
    qrYRatio: 0.337,
    qrSizeRatio: 0.3257,
    qrQuietZone: false,
  },
};

export function getCalibratedQrPreset(
  slugOrName: string | null | undefined
): CalibratedQrTemplatePreset | null {
  if (!slugOrName) return null;
  const key = slugOrName.trim().toLowerCase();
  return QR_TEMPLATE_CALIBRATED_PRESETS[key] ?? null;
}

/**
 * Margem explícita e fixa compartilhada entre preview `<canvas>`, export `.jpg`
 * e composição `sharp` no servidor.
 */
export function resolveQrCodeMargin(qrQuietZone: boolean): 0 | 1 {
  return qrQuietZone ? 1 : 0;
}

/**
 * Converte coordenadas normalizadas (0..1, ancoradas no canto superior esquerdo)
 * para pixels inteiros exatos nas dimensões naturais do template.
 */
export function computeQrCanvasRect(
  naturalWidth: number,
  naturalHeight: number,
  placement: Pick<NormalizedQrPlacement, "qrXRatio" | "qrYRatio" | "qrSizeRatio">
): QrCanvasPixelRect {
  const safeW = Math.max(1, Math.round(naturalWidth));
  const safeH = Math.max(1, Math.round(naturalHeight));
  const left = Math.round(placement.qrXRatio * safeW);
  const top = Math.round(placement.qrYRatio * safeH);
  const size = Math.max(1, Math.round(placement.qrSizeRatio * safeW));
  return { left, top, size };
}

/**
 * Converte coordenadas de ponteiro no `<canvas>` escalado em tela
 * para coordenadas normalizadas (0..1) ancoradas no canto superior esquerdo,
 * centralizando o QR sob o cursor durante o arraste.
 */
export function pointerEventToNormalizedQrPosition(params: {
  readonly clientX: number;
  readonly clientY: number;
  readonly rect: Pick<DOMRect, "left" | "top" | "width" | "height">;
  readonly qrSizeRatio: number;
}): { readonly qrXRatio: number; readonly qrYRatio: number } | null {
  const { clientX, clientY, rect, qrSizeRatio } = params;
  if (rect.width <= 0 || rect.height <= 0) return null;

  const qrPxW = qrSizeRatio * rect.width;
  const maxX = Math.max(0, 1 - qrSizeRatio);
  const maxY = Math.max(0, 1 - qrPxW / rect.height);

  const rawX = (clientX - rect.left - qrPxW / 2) / rect.width;
  const rawY = (clientY - rect.top - qrPxW / 2) / rect.height;

  return {
    qrXRatio: Number(Math.min(maxX, Math.max(0, rawX)).toFixed(4)),
    qrYRatio: Number(Math.min(maxY, Math.max(0, rawY)).toFixed(4)),
  };
}

function loadImageDirect(
  src: string,
  useCrossOrigin: boolean
): Promise<HTMLImageElement> {
  return new Promise((resolve, reject) => {
    const img = new Image();
    if (useCrossOrigin && !src.startsWith("blob:") && !src.startsWith("data:")) {
      img.crossOrigin = "anonymous";
    }
    img.decoding = "async";
    img.onload = () => resolve(img);
    img.onerror = () =>
      reject(new Error("Não foi possível carregar a imagem da arte-base."));
    img.src = src;
  });
}

/**
 * Carrega a imagem do template com `crossOrigin = "anonymous"` para permitir
 * exportação limpa via `canvas.toBlob` / `canvas.toDataURL` sem taint CORS.
 * Se o carregamento direto falhar (ex.: resposta antiga em cache HTTP sem CORS),
 * faz fallback automático via `fetch(..., { mode: "cors", cache: "no-cache" })` + Blob URL.
 */
export async function loadTemplateImageForCanvas(
  src: string
): Promise<HTMLImageElement> {
  try {
    return await loadImageDirect(src, true);
  } catch (directError) {
    if (
      src.startsWith("blob:") ||
      src.startsWith("data:") ||
      typeof fetch !== "function" ||
      typeof URL === "undefined" ||
      typeof URL.createObjectURL !== "function"
    ) {
      throw directError;
    }

    const response = await fetch(src, {
      mode: "cors",
      cache: "no-cache",
    });
    if (!response.ok) {
      throw new Error(
        `Falha ao baixar imagem da arte-base (HTTP ${response.status}).`
      );
    }
    const blob = await response.blob();
    const objectUrl = URL.createObjectURL(blob);
    try {
      return await loadImageDirect(objectUrl, false);
    } finally {
      window.setTimeout(() => URL.revokeObjectURL(objectUrl), 1500);
    }
  }
}

/**
 * Gera um `<canvas>` offscreen contendo apenas o QR Code com `margin` fixa
 * (`1` com quiet zone branca, `0` transparente), pronto para composição direta
 * em `renderQrTemplateToCanvas`.
 */
export async function generateQrSourceCanvas(params: {
  readonly qrUrl: string;
  readonly qrQuietZone: boolean;
  readonly targetSizePx?: number;
}): Promise<HTMLCanvasElement> {
  const qrCanvas = document.createElement("canvas");
  const margin = resolveQrCodeMargin(params.qrQuietZone);
  const width = Math.max(
    128,
    Math.min(2048, Math.round(params.targetSizePx ?? 512))
  );

  await QRCode.toCanvas(qrCanvas, params.qrUrl, {
    errorCorrectionLevel: "M",
    margin,
    width,
    color: {
      dark: "#09090B",
      light: params.qrQuietZone ? "#FFFFFF" : "#00000000",
    },
  });

  return qrCanvas;
}

export interface RenderQrTemplateToCanvasParams {
  readonly canvas: HTMLCanvasElement;
  readonly templateImage: HTMLImageElement | HTMLCanvasElement;
  readonly qrSource: HTMLCanvasElement | HTMLImageElement;
  readonly placement: Pick<
    NormalizedQrPlacement,
    "qrXRatio" | "qrYRatio" | "qrSizeRatio"
  >;
  /**
   * Exibe apenas uma borda guia interna sutil no editor `/admin` (nunca na exportação).
   * Não altera dimensões nem adiciona `fillRect` branco fora do QR.
   */
  readonly showEditorGuide?: boolean;
  /**
   * Limite opcional do maior lado do `<canvas>` em pixels (ex.: `1200` no preview mobile
   * para evitar estouro de memória em templates 3543×3543 no iOS Safari). Quando omitido,
   * utiliza as dimensões naturais completas da imagem-base.
   */
  readonly maxCanvasDimension?: number;
}

/**
 * FONTE ÚNICA DE VERDADE para preview e exportação dos templates de QR Code.
 *
 * - Ajusta `canvas.width` / `canvas.height` para `naturalWidth` / `naturalHeight` reais
 *   (ou escala proporcionalmente preservando 100% da geometria quando `maxCanvasDimension` é definido);
 * - Desenha o template ocupando `(0, 0, canvas.width, canvas.height)`;
 * - Desenha o QR Code exatamente no retângulo `(left, top, size, size)` em pixels proporcionais,
 *   com `imageSmoothingEnabled = false` para nitidez máxima dos módulos;
 * - Não desenha nenhum `fillRect` branco extra fora da área do QR.
 */
export function renderQrTemplateToCanvas(
  params: RenderQrTemplateToCanvasParams
): QrCanvasPixelRect | null {
  const {
    canvas,
    templateImage,
    qrSource,
    placement,
    showEditorGuide = false,
    maxCanvasDimension,
  } = params;

  const naturalWidth =
    "naturalWidth" in templateImage && templateImage.naturalWidth > 0
      ? templateImage.naturalWidth
      : templateImage.width;
  const naturalHeight =
    "naturalHeight" in templateImage && templateImage.naturalHeight > 0
      ? templateImage.naturalHeight
      : templateImage.height;

  if (!naturalWidth || !naturalHeight) return null;

  let targetWidth = naturalWidth;
  let targetHeight = naturalHeight;
  if (
    maxCanvasDimension &&
    maxCanvasDimension > 0 &&
    Math.max(naturalWidth, naturalHeight) > maxCanvasDimension
  ) {
    const scale = maxCanvasDimension / Math.max(naturalWidth, naturalHeight);
    targetWidth = Math.max(1, Math.round(naturalWidth * scale));
    targetHeight = Math.max(1, Math.round(naturalHeight * scale));
  }

  if (canvas.width !== targetWidth) {
    canvas.width = targetWidth;
  }
  if (canvas.height !== targetHeight) {
    canvas.height = targetHeight;
  }

  const ctx = canvas.getContext("2d");
  if (!ctx) return null;

  ctx.clearRect(0, 0, canvas.width, canvas.height);
  ctx.imageSmoothingEnabled = true;
  ctx.drawImage(templateImage, 0, 0, canvas.width, canvas.height);

  const rect = computeQrCanvasRect(canvas.width, canvas.height, placement);

  ctx.save();
  ctx.imageSmoothingEnabled = false;
  ctx.drawImage(qrSource, rect.left, rect.top, rect.size, rect.size);
  ctx.restore();

  if (showEditorGuide) {
    const strokeWidth = Math.max(2, Math.round(canvas.width * 0.004));
    const half = strokeWidth / 2;
    ctx.save();
    ctx.strokeStyle = "#6FA3B8";
    ctx.lineWidth = strokeWidth;
    ctx.strokeRect(
      rect.left + half,
      rect.top + half,
      Math.max(1, rect.size - strokeWidth),
      Math.max(1, rect.size - strokeWidth)
    );
    ctx.restore();
  }

  return rect;
}

/**
 * Exporta o mesmo `<canvas>` renderizado por `renderQrTemplateToCanvas`
 * como arquivo `.jpg` (`quality = 0.95`), garantindo paridade pixel-a-pixel
 * entre preview e download.
 */
export async function exportQrTemplateCanvasToJpeg(
  canvas: HTMLCanvasElement,
  filename: string,
  quality = 0.95
): Promise<void> {
  const safeName = filename.toLowerCase().endsWith(".jpg")
    ? filename
    : `${filename}.jpg`;

  const blob = await new Promise<Blob | null>((resolve) => {
    if (typeof canvas.toBlob === "function") {
      canvas.toBlob((b) => resolve(b), "image/jpeg", quality);
    } else {
      resolve(null);
    }
  });

  if (blob) {
    const objectUrl = URL.createObjectURL(blob);
    try {
      const link = document.createElement("a");
      link.href = objectUrl;
      link.download = safeName;
      document.body.appendChild(link);
      link.click();
      document.body.removeChild(link);
    } finally {
      window.setTimeout(() => URL.revokeObjectURL(objectUrl), 1500);
    }
    return;
  }

  const dataUrl = canvas.toDataURL("image/jpeg", quality);
  const link = document.createElement("a");
  link.href = dataUrl;
  link.download = safeName;
  document.body.appendChild(link);
  link.click();
  document.body.removeChild(link);
}
