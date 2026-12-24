"use client";

const QUARANTINE_IMAGE_MIMES = new Set([
  "image/jpeg",
  "image/png",
  "image/webp",
]);

const QUARANTINE_AUDIO_MIMES = new Set([
  "audio/mpeg",
  "audio/mp3",
  "audio/wav",
  "audio/x-wav",
  "audio/wave",
  "audio/vnd.wave",
  "audio/ogg",
  "application/ogg",
  "audio/mp4",
  "audio/x-m4a",
  "audio/aac",
  "application/octet-stream",
]);

function getLowerExt(filename: string): string {
  const idx = filename.lastIndexOf(".");
  return idx >= 0 ? filename.slice(idx).toLowerCase() : "";
}

/**
 * Normaliza o `Content-Type` para o bucket `iskra-media-quarantine`,
 * cobrindo variações de navegadores mobile (`image/jpg`, `""`, parâmetros `; codecs=...`).
 * Nunca envia cabeçalho fora do conjunto aceito pela quarentena.
 */
export function normalizeQuarantineContentType(params: {
  readonly file: Pick<File, "name" | "type">;
  readonly declaredMime?: string;
  readonly slot: "image" | "audio";
}): string {
  const rawCandidate = (params.declaredMime || params.file.type || "")
    .trim()
    .toLowerCase()
    .split(";")[0]
    ?.trim();

  const ext = getLowerExt(params.file.name);

  if (params.slot === "image") {
    const canonical =
      rawCandidate === "image/jpg" ? "image/jpeg" : rawCandidate;
    if (canonical && QUARANTINE_IMAGE_MIMES.has(canonical)) {
      return canonical;
    }
    if (ext === ".jpg" || ext === ".jpeg") return "image/jpeg";
    if (ext === ".png") return "image/png";
    if (ext === ".webp") return "image/webp";
    return "application/octet-stream";
  }

  if (rawCandidate && QUARANTINE_AUDIO_MIMES.has(rawCandidate)) {
    return rawCandidate;
  }
  if (ext === ".mp3") return "audio/mpeg";
  if (ext === ".wav") return "audio/wav";
  if (ext === ".ogg") return "audio/ogg";
  if (ext === ".m4a") return "audio/mp4";
  return "application/octet-stream";
}

function isRetryableStatus(status: number): boolean {
  return status === 408 || status === 429 || status >= 500;
}

function mapQuarantineHttpError(status: number): string {
  if (status === 413) {
    return "O arquivo ultrapassa o limite máximo permitido para envio.";
  }
  if (status === 415 || status === 400) {
    return "Formato de arquivo não aceito pela quarentena. Verifique o arquivo selecionado e tente novamente.";
  }
  if (status === 401 || status === 403) {
    return "A autorização temporária de envio expirou. Tente enviar novamente.";
  }
  return "Não foi possível enviar o arquivo para a quarentena devido a uma instabilidade temporária. Tente novamente.";
}

function waitMs(ms: number): Promise<void> {
  return new Promise((resolve) => {
    globalThis.setTimeout(resolve, ms);
  });
}

async function isAlreadyUploadedResponse(res: Response): Promise<boolean> {
  if (res.status === 409) return true;
  if (res.status !== 400) return false;
  try {
    const text = await res.text();
    return (
      text.includes("KeyAlreadyExists") ||
      text.includes('"statusCode":"409"') ||
      text.includes('"error":"Duplicate"')
    );
  } catch {
    return false;
  }
}

/**
 * Executa o upload direto (`PUT`) para a Signed Upload URL do Supabase Storage:
 * - Envia `Content-Type` normalizado + `x-upsert: true` (alinhado ao contrato
 *   `createSignedUploadUrl(path, { upsert: true })` e CORS do Supabase Storage);
 * - Faz 1 retentativa automática após `retryDelayMs` (padrão 600 ms) em falhas transitórias de rede/5xx;
 * - Trata resposta `409`/`KeyAlreadyExists` na retentativa como idempotente (arquivo já recebido na 1ª tentativa);
 * - Nunca expõe corpo técnico interno do Supabase Storage nem a URL assinada ao usuário.
 */
export async function uploadFileToQuarantineSignedUrl(params: {
  readonly signedUrl: string;
  readonly file: Blob;
  readonly contentType: string;
  readonly retryDelayMs?: number;
}): Promise<void> {
  const retryDelayMs = params.retryDelayMs ?? 600;
  let lastErrorMessage =
    "Conexão instável ao enviar o arquivo para a quarentena. Verifique sua internet e tente novamente.";

  for (let attempt = 0; attempt < 2; attempt++) {
    try {
      const res = await fetch(params.signedUrl, {
        method: "PUT",
        headers: {
          "Content-Type": params.contentType,
          "x-upsert": "true",
        },
        body: params.file,
      });

      if (res.ok) {
        return;
      }

      if (attempt > 0 && (await isAlreadyUploadedResponse(res))) {
        return;
      }

      if (typeof console !== "undefined" && typeof console.warn === "function") {
        console.warn("[ISKRA:quarantine-upload]", {
          status: res.status,
          attempt: attempt + 1,
        });
      }

      lastErrorMessage = mapQuarantineHttpError(res.status);
      if (attempt === 0 && isRetryableStatus(res.status)) {
        await waitMs(retryDelayMs);
        continue;
      }
      throw new Error(lastErrorMessage);
    } catch (err) {
      // Se já é erro HTTP não-retentável mapeado acima, propaga imediatamente
      if (
        err instanceof Error &&
        err.message === lastErrorMessage &&
        attempt > 0
      ) {
        throw err;
      }
      if (
        err instanceof Error &&
        (err.message.includes("limite máximo") ||
          err.message.includes("não aceito") ||
          err.message.includes("expirou"))
      ) {
        throw err;
      }

      if (attempt === 0) {
        await waitMs(retryDelayMs);
        continue;
      }
      throw new Error(lastErrorMessage);
    }
  }

  throw new Error(lastErrorMessage);
}
