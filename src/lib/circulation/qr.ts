import "server-only";
import QRCode from "qrcode";
import { buildQrPublicUrl } from "./vulgo";

/**
 * Gera QR Code permanente em SVG para distribuição física / impressão vetorial (Seção 1.2).
 */
export async function generateArtworkQrSvg(
  qrCode: string,
  siteUrl?: string
): Promise<string> {
  const url = buildQrPublicUrl(qrCode, siteUrl);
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
 * Gera QR Code permanente em PNG (alta definição, pronto para impressão/adesivo — Seção 1.2).
 */
export async function generateArtworkQrPng(
  qrCode: string,
  siteUrl?: string
): Promise<Buffer> {
  const url = buildQrPublicUrl(qrCode, siteUrl);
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
