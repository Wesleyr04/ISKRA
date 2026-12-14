"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import {
  artistUpsertSchema,
  editorialNoteUpsertSchema,
  moderationDecisionSchema,
  postStatusUpdateSchema,
  postUpsertSchema,
  projectUpsertSchema,
  type ArtistUpsertInput,
  type EditorialNoteUpsertInput,
  type ModerationDecisionInput,
  type PostUpsertInput,
  type ProjectUpsertInput,
} from "@/domain/schemas/admin.schema";
import { AuthGuardError, requireStaffRole } from "@/services/auth.service";
import { supabaseAdminRepository } from "@/repositories/supabase/supabase-admin.repository";
import { createSupabaseServerClient } from "@/lib/supabase/server";

export interface ActionResult<T = undefined> {
  readonly ok: boolean;
  readonly message: string;
  readonly data?: T;
}

function handleActionError<T = undefined>(error: unknown): ActionResult<T> {
  if (error instanceof AuthGuardError) {
    return { ok: false, message: error.message };
  }
  if (error instanceof Error) {
    return { ok: false, message: error.message };
  }
  return { ok: false, message: "Erro inesperado ao executar operação administrativa." };
}

export async function savePostAction(
  rawInput: PostUpsertInput
): Promise<ActionResult<{ id: string; slug: string }>> {
  try {
    const staff = await requireStaffRole(["admin", "editor"]);
    const parsed = postUpsertSchema.safeParse(rawInput);

    if (!parsed.success) {
      return {
        ok: false,
        message: parsed.error.issues[0]?.message ?? "Dados inválidos para publicação.",
      };
    }

    const saved = await supabaseAdminRepository.upsertPost(
      parsed.data,
      staff.id
    );

    revalidatePath("/");
    revalidatePath("/explorar");
    revalidatePath("/admin");
    revalidatePath("/admin/publicacoes");

    return {
      ok: true,
      message: "Publicação salva com sucesso.",
      data: saved,
    };
  } catch (error) {
    return handleActionError(error);
  }
}

export async function updatePostStatusAction(rawInput: {
  postId: string;
  status: "draft" | "scheduled" | "published" | "archived";
}): Promise<ActionResult> {
  try {
    await requireStaffRole(["admin", "editor"]);
    const parsed = postStatusUpdateSchema.safeParse(rawInput);
    if (!parsed.success) {
      return { ok: false, message: "Status ou identificador inválido." };
    }

    await supabaseAdminRepository.updatePostStatus(
      parsed.data.postId,
      parsed.data.status
    );

    revalidatePath("/");
    revalidatePath("/admin");
    revalidatePath("/admin/publicacoes");

    return { ok: true, message: "Status atualizado." };
  } catch (error) {
    return handleActionError(error);
  }
}

export async function createEditorialNoteAction(
  rawInput: EditorialNoteUpsertInput
): Promise<ActionResult> {
  try {
    const staff = await requireStaffRole(["admin", "editor"]);
    const parsed = editorialNoteUpsertSchema.safeParse(rawInput);

    if (!parsed.success) {
      return {
        ok: false,
        message: parsed.error.issues[0]?.message ?? "Nota editorial inválida.",
      };
    }

    await supabaseAdminRepository.createEditorialNote(parsed.data, staff.id);

    revalidatePath("/");
    revalidatePath("/admin");
    revalidatePath("/admin/notas");

    return { ok: true, message: "Nota editorial registrada." };
  } catch (error) {
    return handleActionError(error);
  }
}

export async function createArtistAction(
  rawInput: ArtistUpsertInput
): Promise<ActionResult> {
  try {
    await requireStaffRole(["admin", "editor"]);
    const parsed = artistUpsertSchema.safeParse(rawInput);
    if (!parsed.success) {
      return {
        ok: false,
        message: parsed.error.issues[0]?.message ?? "Dados de artista inválidos.",
      };
    }

    await supabaseAdminRepository.createArtist(parsed.data);

    revalidatePath("/explorar");
    revalidatePath("/admin/artistas");

    return { ok: true, message: "Artista cadastrado." };
  } catch (error) {
    return handleActionError(error);
  }
}

export async function createProjectAction(
  rawInput: ProjectUpsertInput
): Promise<ActionResult> {
  try {
    await requireStaffRole(["admin", "editor"]);
    const parsed = projectUpsertSchema.safeParse(rawInput);
    if (!parsed.success) {
      return {
        ok: false,
        message: parsed.error.issues[0]?.message ?? "Dados de projeto inválidos.",
      };
    }

    await supabaseAdminRepository.createProject(parsed.data);

    revalidatePath("/explorar");
    revalidatePath("/admin/artistas");

    return { ok: true, message: "Projeto cadastrado." };
  } catch (error) {
    return handleActionError(error);
  }
}

export async function moderateCommentAction(
  rawInput: ModerationDecisionInput
): Promise<ActionResult> {
  try {
    const staff = await requireStaffRole(["admin", "editor"]);
    const parsed = moderationDecisionSchema.safeParse(rawInput);
    if (!parsed.success) {
      return { ok: false, message: "Decisão de moderação inválida." };
    }

    await supabaseAdminRepository.moderateComment(parsed.data, staff.id);

    revalidatePath("/admin");
    revalidatePath("/admin/moderacao");

    return { ok: true, message: "Comentário moderado." };
  } catch (error) {
    return handleActionError(error);
  }
}

export async function moderateSubmissionAction(
  rawInput: ModerationDecisionInput
): Promise<ActionResult> {
  try {
    const staff = await requireStaffRole(["admin", "editor"]);
    const parsed = moderationDecisionSchema.safeParse(rawInput);
    if (!parsed.success) {
      return { ok: false, message: "Decisão de moderação inválida." };
    }

    await supabaseAdminRepository.moderateSubmission(parsed.data, staff.id);

    revalidatePath("/admin");
    revalidatePath("/admin/moderacao");

    return { ok: true, message: "Submissão atualizada." };
  } catch (error) {
    return handleActionError(error);
  }
}

export async function signOutAdminAction(): Promise<void> {
  const supabase = await createSupabaseServerClient();
  if (supabase) {
    await supabase.auth.signOut();
  }
  redirect("/admin/login");
}
