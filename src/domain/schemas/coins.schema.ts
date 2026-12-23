import { z } from "zod";
import { STREET_COIN_VALUES, type StreetCoinValue } from "@/domain/types/coins";

export const throwStreetCoinInputSchema = z
  .object({
    coinValue: z.union(
      [z.literal(1), z.literal(2), z.literal(3), z.literal(4)],
      { message: "Escolha uma moeda válida (4, 3, 2 ou 1)." }
    ),
  })
  .strict();

export type ThrowStreetCoinInput = z.infer<typeof throwStreetCoinInputSchema>;

export function isStreetCoinValue(value: unknown): value is StreetCoinValue {
  return (
    typeof value === "number" &&
    (STREET_COIN_VALUES as readonly number[]).includes(value)
  );
}
