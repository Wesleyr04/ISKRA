export interface QrPromoTemplateRecord {
  readonly id: string;
  readonly name: string;
  readonly slug: string;
  readonly description: string | null;
  readonly image_bucket: "iskra-media-public";
  readonly image_path: string;
  readonly image_width: number;
  readonly image_height: number;
  readonly qr_x_ratio: number;
  readonly qr_y_ratio: number;
  readonly qr_size_ratio: number;
  readonly qr_quiet_zone: boolean;
  readonly active: boolean;
  readonly display_order: number;
  readonly created_at: string;
  readonly updated_at: string;
}

export interface PublicQrPromoTemplateDTO {
  readonly id: string;
  readonly slug: string;
  readonly name: string;
  readonly description: string | null;
  readonly imageUrl: string;
  readonly imageWidth: number;
  readonly imageHeight: number;
  readonly qrXRatio: number;
  readonly qrYRatio: number;
  readonly qrSizeRatio: number;
  readonly qrQuietZone: boolean;
  readonly displayOrder: number;
}

export interface AdminQrPromoTemplateDTO extends PublicQrPromoTemplateDTO {
  readonly imagePath: string;
  readonly active: boolean;
  readonly createdAt: string;
  readonly updatedAt: string;
}

export interface QrPlacementPixels {
  readonly left: number;
  readonly top: number;
  readonly size: number;
}
