import "server-only";
import QRCode from "qrcode";
import { resolvePublicSiteUrl } from "@/lib/site-url";
import { buildQrPublicUrl } from "./vulgo";

/**
 * Monta a URL pública absoluta da rota institucional `/sinal` (sem jamais emitir localhost em produção).
 */
export function buildSinalPublicUrl(siteUrl?: string): string {
  const base =
    siteUrl && siteUrl.trim().length > 0
      ? siteUrl.trim().replace(/\/+$/, "")
      : resolvePublicSiteUrl();
  return `${base}/sinal`;
}

/**
 * Gera QR Code permanente em SVG para qualquer URL pública já validada (padrão oficial 512px).
 */
export async function generateUrlQrSvg(url: string): Promise<string> {
  return QRCode.toString(url, {
    type: "svg",
    errorCorrectionLevel: "M",
    margin: 2,
    width: 512,
    color: {
      dark: "#09090B",
      light: "#FFFFFF",
    },
  });
}

/**
 * Gera QR Code permanente em PNG (alta definição 768px, pronto para impressão/adesivo).
 */
export async function generateUrlQrPng(url: string): Promise<Buffer> {
  return QRCode.toBuffer(url, {
    type: "png",
    errorCorrectionLevel: "M",
    margin: 2,
    width: 768,
    color: {
      dark: "#09090B",
      light: "#FFFFFF",
    },
  });
}

/**
 * Gera QR Code permanente em SVG para distribuição física / impressão vetorial (Seção 1.2).
 */
export async function generateArtworkQrSvg(
  qrCode: string,
  siteUrl?: string
): Promise<string> {
  const url = buildQrPublicUrl(qrCode, siteUrl);
  return generateUrlQrSvg(url);
}

/**
 * Gera QR Code permanente em PNG (alta definição, pronto para impressão/adesivo — Seção 1.2).
 */
export async function generateArtworkQrPng(
  qrCode: string,
  siteUrl?: string
): Promise<Buffer> {
  const url = buildQrPublicUrl(qrCode, siteUrl);
  return generateUrlQrPng(url);
}
