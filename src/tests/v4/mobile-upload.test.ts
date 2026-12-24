import sharp from "sharp";
import { describe, expect, it } from "vitest";
import { V4_MEDIA_LIMITS } from "@/domain/schemas/circulation.schema";
import {
  inspectAndReprocessImage,
  MediaInspectionError,
} from "@/lib/circulation/media-inspector";

describe("ISKRA v4.6 — Upload JPEG Mobile (alta resolução, remoção EXIF/GPS e hash SHA-256)", () => {
  it("aceita JPEG real de alta resolução de celular (>4096px, progressivo, com EXIF e bytes finais extras), gera fileHash SHA-256 e rejeita >20 MB ou truncado", async () => {
    const highResJpeg = await sharp({
      create: {
        width: 4800,
        height: 3600,
        channels: 3,
        background: { r: 34, g: 31, b: 29 },
      },
    })
      .withMetadata({
        exif: {
          IFD0: {
            Make: "AndroidCamera",
            Model: "Pixel-Test",
            Copyright: "SENSITIVE-LOCATION-TAG",
          },
        },
      })
      .jpeg({ quality: 82, progressive: true })
      .toBuffer();

    const jpegWithTrailingMotionData = Buffer.concat([
      highResJpeg,
      Buffer.from("MPF_EXTRA_TRAILING_BYTES_ANDROID_CAMERA"),
    ]);

    const result = await inspectAndReprocessImage({
      buffer: jpegWithTrailingMotionData,
      declaredMime: "IMAGE/JPG",
    });

    expect(result.mimeType).toBe("image/webp");
    expect(result.width).toBeLessThanOrEqual(
      V4_MEDIA_LIMITS.maxOutputImageDimensionPx
    );
    expect(result.height).toBeLessThanOrEqual(
      V4_MEDIA_LIMITS.maxOutputImageDimensionPx
    );
    expect(result.width).toBe(2560);
    expect(result.height).toBe(1920);
    expect(result.fileHash).toMatch(/^[a-f0-9]{64}$/);

    const metaAfter = await sharp(result.buffer).metadata();
    expect(metaAfter.exif).toBeUndefined();
    expect(result.buffer.toString("latin1")).not.toContain(
      "SENSITIVE-LOCATION-TAG"
    );

    const over20Mb = Buffer.alloc(V4_MEDIA_LIMITS.maxImageSizeBytes + 16, 0xff);
    await expect(
      inspectAndReprocessImage({ buffer: over20Mb, declaredMime: "image/jpeg" })
    ).rejects.toMatchObject({ code: "FILE_TOO_LARGE" });

    const truncated = highResJpeg.subarray(0, 64);
    await expect(
      inspectAndReprocessImage({ buffer: truncated, declaredMime: "image/jpeg" })
    ).rejects.toBeInstanceOf(MediaInspectionError);
  });
});
