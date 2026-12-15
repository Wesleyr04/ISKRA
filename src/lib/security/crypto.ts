import crypto from "node:crypto";

export function sha256Hex(input: string): string {
  return crypto.createHash("sha256").update(input, "utf8").digest("hex");
}

export function generateOpaqueToken(bytes = 32): string {
  return crypto.randomBytes(bytes).toString("hex");
}

export function computeHmacSha256Hex(payload: string, secret: string): string {
  return crypto
    .createHmac("sha256", secret)
    .update(payload, "utf8")
    .digest("hex");
}

/**
 * Comparação em tempo constante contra ataques de timing em assinaturas de webhook.
 */
export function verifyHmacSha256Signature(
  rawPayload: string,
  receivedSignature: string | null | undefined,
  secret: string
): boolean {
  if (!receivedSignature || !secret) return false;

  const cleanSig = receivedSignature.trim().replace(/^sha256=/i, "");
  if (!/^[a-f0-9]{64}$/i.test(cleanSig)) {
    return false;
  }

  const expected = computeHmacSha256Hex(rawPayload, secret);
  const receivedBuf = Buffer.from(cleanSig, "hex");
  const expectedBuf = Buffer.from(expected, "hex");

  if (receivedBuf.length !== expectedBuf.length) {
    return false;
  }

  return crypto.timingSafeEqual(receivedBuf, expectedBuf);
}
