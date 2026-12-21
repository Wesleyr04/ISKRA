import { afterEach, describe, expect, it, vi } from "vitest";
import { GET as getQrRoute } from "@/app/api/artworks/[id]/qr/route";
import {
  generateArtworkQrPng,
  generateArtworkQrSvg,
} from "@/lib/circulation/qr";
import { buildQrPublicUrl } from "@/lib/circulation/vulgo";
import {
  resolvePublicSiteUrl,
  SiteUrlConfigurationError,
  tryResolvePublicSiteUrl,
} from "@/lib/site-url";

describe("ISKRA v4.4 — Resolução segura de URL pública e geração de QR Code", () => {
  afterEach(() => {
    vi.unstubAllEnvs();
  });

  it("prioriza NEXT_PUBLIC_SITE_URL (HTTPS) acima de VERCEL_PROJECT_PRODUCTION_URL e headers em produção", () => {
    const resolved = resolvePublicSiteUrl({
      env: {
        NODE_ENV: "production",
        VERCEL: "1",
        NEXT_PUBLIC_SITE_URL: "https://iskra.art.br/",
        VERCEL_PROJECT_PRODUCTION_URL: "iskra-kappa.vercel.app",
        VERCEL_URL: "iskra-preview-abc123.vercel.app",
      },
      headers: new Headers({
        "x-forwarded-proto": "https",
        "x-forwarded-host": "outro.example.com",
      }),
    });

    expect(resolved).toBe("https://iskra.art.br");
  });

  it("usa VERCEL_PROJECT_PRODUCTION_URL (com https://) quando NEXT_PUBLIC_SITE_URL não está configurado ou é localhost/http em produção", () => {
    const withoutPublicVar = resolvePublicSiteUrl({
      env: {
        NODE_ENV: "production",
        VERCEL: "1",
        VERCEL_PROJECT_PRODUCTION_URL: "iskra-kappa.vercel.app",
        VERCEL_URL: "iskra-git-feat-iskra-v4-preview.vercel.app",
      },
    });
    expect(withoutPublicVar).toBe("https://iskra-kappa.vercel.app");

    const withMisconfiguredLocalhost = resolvePublicSiteUrl({
      env: {
        NODE_ENV: "production",
        VERCEL: "1",
        NEXT_PUBLIC_SITE_URL: "http://localhost:3000",
        VERCEL_PROJECT_PRODUCTION_URL: "iskra-kappa.vercel.app",
      },
    });
    expect(withMisconfiguredLocalhost).toBe("https://iskra-kappa.vercel.app");

    const withHttpInProd = resolvePublicSiteUrl({
      env: {
        NODE_ENV: "production",
        NEXT_PUBLIC_SITE_URL: "http://iskra-kappa.vercel.app",
        VERCEL_PROJECT_PRODUCTION_URL: "iskra-kappa.vercel.app",
      },
    });
    expect(withHttpInProd).toBe("https://iskra-kappa.vercel.app");
  });

  it("ignora VERCEL_URL puro de preview para nunca gerar QR permanente apontando para deploy efêmero", () => {
    const envOnlyPreview: NodeJS.ProcessEnv = {
      NODE_ENV: "production",
      VERCEL: "1",
      VERCEL_ENV: "preview",
      VERCEL_URL: "iskra-preview-ephemeral-123.vercel.app",
    };

    expect(tryResolvePublicSiteUrl({ env: envOnlyPreview })).toBeUndefined();
    expect(() => resolvePublicSiteUrl({ env: envOnlyPreview })).toThrow(
      SiteUrlConfigurationError
    );
  });

  it("usa cabeçalhos da requisição HTTPS não-local como fallback de 3ª prioridade, mas bloqueia localhost em produção", () => {
    const fromHeaders = resolvePublicSiteUrl({
      env: { NODE_ENV: "production" },
      headers: new Headers({
        "x-forwarded-proto": "https",
        "x-forwarded-host": "iskra-kappa.vercel.app",
      }),
    });
    expect(fromHeaders).toBe("https://iskra-kappa.vercel.app");

    expect(() =>
      resolvePublicSiteUrl({
        env: { NODE_ENV: "production" },
        headers: new Headers({
          "x-forwarded-proto": "http",
          host: "localhost:3000",
        }),
        requestUrl: "http://localhost:3000/api/artworks",
      })
    ).toThrow(SiteUrlConfigurationError);
  });

  it("usa http://localhost:3000 apenas em desenvolvimento local", () => {
    const devUrl = resolvePublicSiteUrl({
      env: { NODE_ENV: "development" },
    });
    expect(devUrl).toBe("http://localhost:3000");

    expect(() =>
      resolvePublicSiteUrl({
        env: { NODE_ENV: "production", VERCEL: "1" },
      })
    ).toThrow(SiteUrlConfigurationError);
  });

  it("garante que buildQrPublicUrl e generateArtworkQrSvg/Png nunca emitam localhost em produção/Vercel", async () => {
    vi.stubEnv("NODE_ENV", "production");
    vi.stubEnv("VERCEL", "1");
    vi.stubEnv("NEXT_PUBLIC_SITE_URL", "");
    vi.stubEnv("VERCEL_PROJECT_PRODUCTION_URL", "iskra-kappa.vercel.app");

    // Mesmo se um chamador passar localhost por engano em produção, é reescrito para a origem pública
    const url = buildQrPublicUrl("A9k2M1pQ7xZ4", "http://localhost:3000");
    expect(url).toBe("https://iskra-kappa.vercel.app/q/A9k2M1pQ7xZ4");
    expect(url).not.toContain("localhost");

    const svg = await generateArtworkQrSvg("A9k2M1pQ7xZ4");
    const png = await generateArtworkQrPng("A9k2M1pQ7xZ4");
    expect(svg).toContain("<svg");
    expect(png.subarray(0, 8).toString("hex")).toBe("89504e470d0a1a0a");
  });

  it("retorna QR SVG em /api/artworks/[id]/qr usando VERCEL_PROJECT_PRODUCTION_URL em produção e 503 se nenhuma URL pública existir", async () => {
    vi.stubEnv("NODE_ENV", "production");
    vi.stubEnv("VERCEL", "1");
    vi.stubEnv("NEXT_PUBLIC_SUPABASE_URL", "");
    vi.stubEnv("SUPABASE_SERVICE_ROLE_KEY", "");
    vi.stubEnv("NEXT_PUBLIC_SITE_URL", "");
    vi.stubEnv("VERCEL_PROJECT_PRODUCTION_URL", "iskra-kappa.vercel.app");

    const okResponse = await getQrRoute(
      new Request("https://iskra-kappa.vercel.app/api/artworks/A9k2M1pQ7xZ4/qr?format=svg"),
      { params: Promise.resolve({ id: "A9k2M1pQ7xZ4" }) }
    );
    expect(okResponse.status).toBe(200);
    expect(okResponse.headers.get("Content-Type")).toContain("image/svg+xml");

    vi.stubEnv("VERCEL_PROJECT_PRODUCTION_URL", "");
    const failResponse = await getQrRoute(
      new Request("http://localhost:3000/api/artworks/A9k2M1pQ7xZ4/qr?format=svg"),
      { params: Promise.resolve({ id: "A9k2M1pQ7xZ4" }) }
    );
    expect(failResponse.status).toBe(503);
    const body = await failResponse.json();
    expect(body.error).toBe("SITE_URL_NOT_CONFIGURED");
  });
});
