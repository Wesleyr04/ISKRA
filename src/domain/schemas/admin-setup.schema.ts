import { z } from "zod";

export const ADMIN_SETUP_MIN_PASSWORD_LENGTH = 12 as const;

export const adminBootstrapRequestSchema = z
  .object({
    email: z
      .string()
      .trim()
      .toLowerCase()
      .email("Informe um endereço de e-mail válido.")
      .max(160, "O e-mail excede o limite de caracteres."),
    password: z
      .string()
      .min(
        ADMIN_SETUP_MIN_PASSWORD_LENGTH,
        `A senha deve ter pelo menos ${ADMIN_SETUP_MIN_PASSWORD_LENGTH} caracteres.`
      )
      .max(128, "A senha deve ter no máximo 128 caracteres."),
    confirmPassword: z.string().min(1, "Confirme a senha."),
    setupSecret: z
      .string()
      .trim()
      .min(1, "Informe o código de ativação.")
      .max(256, "Código de ativação inválido."),
  })
  .strict()
  .superRefine((data, ctx) => {
    if (data.password !== data.confirmPassword) {
      ctx.addIssue({
        code: z.ZodIssueCode.custom,
        path: ["confirmPassword"],
        message: "A confirmação de senha não confere.",
      });
    }
  });

export type AdminBootstrapInput = z.infer<typeof adminBootstrapRequestSchema>;
