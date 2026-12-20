import "server-only";
import crypto from "node:crypto";

function deriveScryptAsync(
  password: string,
  salt: Buffer,
  keylen: number,
  options: crypto.ScryptOptions
): Promise<Buffer> {
  return new Promise((resolve, reject) => {
    crypto.scrypt(password, salt, keylen, options, (err, derivedKey) => {
      if (err) reject(err);
      else resolve(derivedKey);
    });
  });
}

const SCRYPT_N = 16384;
const SCRYPT_R = 8;
const SCRYPT_P = 1;
const SCRYPT_KEYLEN = 32;
const SALT_BYTES = 16;

// Alfabeto sem caracteres visualmente ambíguos (0, O, 1, I, l) para PINs gerados automaticamente
const PIN_GENERATOR_ALPHABET = "23456789ABCDEFGHJKLMNPQRSTUVWXYZabcdefghjkmnpqrstuvwxyz";

/**
 * Gera PIN automático com alta entropia (padrão 8 caracteres) via `crypto.randomBytes`.
 */
export function generateHighEntropyPin(length = 8): string {
  const safeLen = Math.min(12, Math.max(6, length));
  const alphabetLen = PIN_GENERATOR_ALPHABET.length;
  const maxValidByte = Math.floor(256 / alphabetLen) * alphabetLen;
  const chars: string[] = [];

  while (chars.length < safeLen) {
    const bytes = crypto.randomBytes(safeLen * 2);
    for (let i = 0; i < bytes.length && chars.length < safeLen; i++) {
      if (bytes[i] < maxValidByte) {
        chars.push(PIN_GENERATOR_ALPHABET[bytes[i] % alphabetLen]);
      }
    }
  }

  return chars.join("");
}

/**
 * Deriva hash criptográfico de PIN usando `scrypt` com salt individual aleatório.
 * Formato persistido: `scrypt$<N>$<r>$<p>$<saltHex>$<hashHex>`.
 * Jamais armazenar PIN em texto puro nem expor este hash em APIs ou logs.
 */
export async function hashPinScrypt(pin: string): Promise<string> {
  const salt = crypto.randomBytes(SALT_BYTES);
  const derived = await deriveScryptAsync(pin, salt, SCRYPT_KEYLEN, {
    N: SCRYPT_N,
    r: SCRYPT_R,
    p: SCRYPT_P,
  });

  return `scrypt$${SCRYPT_N}$${SCRYPT_R}$${SCRYPT_P}$${salt.toString("hex")}$${derived.toString("hex")}`;
}

/**
 * Valida PIN em tempo constante (`crypto.timingSafeEqual`) contra o hash armazenado.
 */
export async function verifyPinScrypt(
  pin: string,
  storedHash: string
): Promise<boolean> {
  const parts = storedHash.split("$");
  if (parts.length !== 6 || parts[0] !== "scrypt") {
    return false;
  }

  const N = Number(parts[1]);
  const r = Number(parts[2]);
  const p = Number(parts[3]);
  const saltHex = parts[4];
  const expectedHex = parts[5];

  if (
    !Number.isInteger(N) ||
    !Number.isInteger(r) ||
    !Number.isInteger(p) ||
    !/^[a-f0-9]+$/i.test(saltHex) ||
    !/^[a-f0-9]+$/i.test(expectedHex)
  ) {
    return false;
  }

  const salt = Buffer.from(saltHex, "hex");
  const expected = Buffer.from(expectedHex, "hex");
  if (expected.length === 0) return false;

  const derived = await deriveScryptAsync(pin, salt, expected.length, {
    N,
    r,
    p,
  });

  if (derived.length !== expected.length) {
    return false;
  }

  return crypto.timingSafeEqual(derived, expected);
}

export interface PinBruteForcePolicy {
  readonly failedAttempts: number;
  readonly lockedUntilIso: string | null;
  readonly retryAfterSeconds: number;
}

/**
 * Política progressiva contra força bruta por participante (Seção 2.2):
 * - Tentativas 1..3: sem bloqueio prolongado (apenas registro);
 * - Tentativa 4: bloqueio temporário de 30s;
 * - Tentativa 5: bloqueio temporário de 120s (2 min);
 * - Tentativa 6..7: bloqueio temporário de 300s (5 min);
 * - Tentativa 8+: bloqueio limitado a 900s (15 min) — evita indisponibilidade indefinida
 *   do vulgo legítimo por ataques de terceiros.
 */
export function computePinLockPolicy(
  nextFailedAttempts: number,
  now: Date = new Date()
): PinBruteForcePolicy {
  let lockSeconds = 0;

  if (nextFailedAttempts === 4) {
    lockSeconds = 30;
  } else if (nextFailedAttempts === 5) {
    lockSeconds = 120;
  } else if (nextFailedAttempts === 6 || nextFailedAttempts === 7) {
    lockSeconds = 300;
  } else if (nextFailedAttempts >= 8) {
    lockSeconds = 900;
  }

  const lockedUntilIso =
    lockSeconds > 0
      ? new Date(now.getTime() + lockSeconds * 1000).toISOString()
      : null;

  return {
    failedAttempts: nextFailedAttempts,
    lockedUntilIso,
    retryAfterSeconds: lockSeconds,
  };
}
