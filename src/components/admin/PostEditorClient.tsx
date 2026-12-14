"use client";

import * as React from "react";
import { Plus, Trash2 } from "lucide-react";
import { Button, Input } from "@/components/ui";
import {
  POST_FORMAT_LABELS,
  type PostBlockType,
  type PostFormat,
} from "@/domain/types/iskra";
import { savePostAction } from "@/actions/admin.actions";

interface DraftBlock {
  readonly id: string;
  readonly block_type: PostBlockType;
  readonly layout_variant: "default" | "wide" | "full" | "offset_left" | "offset_right" | "pair";
  readonly content_text: string;
  readonly secondary_text: string;
  readonly external_url: string;
  readonly caption: string;
}

const FORMAT_HINTS: Record<PostFormat, string> = {
  article: "Texto desenvolvido com seções, citações e imagens opcionais.",
  note: "Publicação breve no feed com página própria (subtítulo e capa são opcionais).",
  visual_essay: "Narrativa conduzida por imagens e legendas em proporções variadas.",
  discovery: "Apresentação curatorial de artista, exposição ou projeto independente.",
  process: "Bastidores de ateliê, provas, vídeos e observações de experimentação.",
  interview: "Conversa estruturada em blocos de pergunta e resposta + citações.",
  reference: "Arquivo de referências, livros, filmes, música e links comentados.",
  commercial: "Apresentação contextualizada de obra/edição conectada à Galeria.",
};

function slugify(value: string): string {
  return value
    .normalize("NFD")
    .replace(/\p{Diacritic}/gu, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "");
}

export function PostEditorClient() {
  const [format, setFormat] = React.useState<PostFormat>("article");
  const [status, setStatus] = React.useState<
    "draft" | "scheduled" | "published" | "archived"
  >("draft");
  const [title, setTitle] = React.useState("");
  const [slug, setSlug] = React.useState("");
  const [subtitle, setSubtitle] = React.useState("");
  const [excerpt, setExcerpt] = React.useState("");
  const [readingTime, setReadingTime] = React.useState("3");
  const [scheduledFor, setScheduledFor] = React.useState("");
  const [commentsEnabled, setCommentsEnabled] = React.useState(false);
  const [macroFeatured, setMacroFeatured] = React.useState(false);
  const [blocks, setBlocks] = React.useState<DraftBlock[]>([
    {
      id: "blk-1",
      block_type: "paragraph",
      layout_variant: "default",
      content_text: "",
      secondary_text: "",
      external_url: "",
      caption: "",
    },
  ]);

  const [feedback, setFeedback] = React.useState<{
    ok: boolean;
    message: string;
  } | null>(null);
  const [saving, setSaving] = React.useState(false);

  const showSubtitleField = format !== "note";

  const addBlock = (type: PostBlockType) => {
    setBlocks((prev) => [
      ...prev,
      {
        id: `blk-${prev.length + 1}-${Date.now()}`,
        block_type: type,
        layout_variant: "default",
        content_text: "",
        secondary_text: "",
        external_url: "",
        caption: "",
      },
    ]);
  };

  const updateBlock = (id: string, patch: Partial<DraftBlock>) => {
    setBlocks((prev) =>
      prev.map((block) => (block.id === id ? { ...block, ...patch } : block))
    );
  };

  const removeBlock = (id: string) => {
    setBlocks((prev) => (prev.length > 1 ? prev.filter((b) => b.id !== id) : prev));
  };

  const handleSubmit = async (event: React.FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setSaving(true);
    setFeedback(null);

    try {
      const result = await savePostAction({
        slug: slug || slugify(title),
        format,
        status,
        title,
        subtitle: showSubtitleField ? subtitle : "",
        excerpt,
        cover_aspect: "landscape",
        is_macro_featured: macroFeatured,
        comments_enabled: commentsEnabled,
        reading_time_minutes: Number(readingTime) || 3,
        scheduled_for: status === "scheduled" ? scheduledFor : "",
        blocks: blocks.map((b, idx) => ({
          position: idx,
          block_type: b.block_type,
          layout_variant: b.layout_variant,
          content_text: b.content_text || undefined,
          secondary_text: b.secondary_text || undefined,
          external_url: b.external_url || "",
          caption: b.caption || undefined,
        })),
      });

      setFeedback({ ok: result.ok, message: result.message });
    } finally {
      setSaving(false);
    }
  };

  return (
    <form onSubmit={handleSubmit} className="max-w-4xl space-y-8">
      {/* Seleção de formato e status */}
      <div className="grid gap-5 border border-stone bg-surface-elevated p-6 sm:grid-cols-2">
        <div className="space-y-1.5">
          <label
            htmlFor="post-format"
            className="font-tech text-[11px] font-medium tracking-[0.14em] text-muted-foreground uppercase"
          >
            Formato editorial
          </label>
          <select
            id="post-format"
            value={format}
            onChange={(e) => setFormat(e.target.value as PostFormat)}
            className="h-11 w-full border border-stone bg-paper px-3 font-sans text-sm text-charcoal"
          >
            {(Object.keys(POST_FORMAT_LABELS) as PostFormat[]).map((key) => (
              <option key={key} value={key}>
                {POST_FORMAT_LABELS[key]}
              </option>
            ))}
          </select>
          <p className="font-sans text-xs text-muted-foreground">
            {FORMAT_HINTS[format]}
          </p>
        </div>

        <div className="space-y-1.5">
          <label
            htmlFor="post-status"
            className="font-tech text-[11px] font-medium tracking-[0.14em] text-muted-foreground uppercase"
          >
            Status de publicação
          </label>
          <select
            id="post-status"
            value={status}
            onChange={(e) =>
              setStatus(
                e.target.value as "draft" | "scheduled" | "published" | "archived"
              )
            }
            className="h-11 w-full border border-stone bg-paper px-3 font-sans text-sm text-charcoal"
          >
            <option value="draft">Rascunho</option>
            <option value="scheduled">Agendada</option>
            <option value="published">Publicada</option>
            <option value="archived">Arquivada</option>
          </select>
        </div>
      </div>

      {/* Campos principais adaptáveis ao formato */}
      <div className="space-y-5">
        <Input
          label="Título"
          value={title}
          onChange={(e) => {
            setTitle(e.target.value);
            if (!slug) setSlug(slugify(e.target.value));
          }}
          placeholder="Título da publicação"
          required
        />

        <div className="grid gap-5 sm:grid-cols-2">
          <Input
            label="Slug semântico (URL)"
            value={slug}
            onChange={(e) => setSlug(slugify(e.target.value))}
            placeholder="exemplo-de-url-editorial"
            required
          />
          <Input
            label="Tempo de leitura (minutos)"
            type="number"
            min={1}
            max={120}
            value={readingTime}
            onChange={(e) => setReadingTime(e.target.value)}
          />
        </div>

        {showSubtitleField ? (
          <Input
            label="Subtítulo (opcional)"
            value={subtitle}
            onChange={(e) => setSubtitle(e.target.value)}
            placeholder="Linha de apoio editorial"
          />
        ) : null}

        {status === "scheduled" ? (
          <Input
            label="Agendar publicação para"
            type="datetime-local"
            value={scheduledFor}
            onChange={(e) => setScheduledFor(e.target.value)}
            required
          />
        ) : null}

        <div className="space-y-1.5">
          <label
            htmlFor="post-excerpt"
            className="font-tech text-[11px] font-medium tracking-[0.14em] text-muted-foreground uppercase"
          >
            Resumo editorial (Excerto no feed)
          </label>
          <textarea
            id="post-excerpt"
            rows={3}
            value={excerpt}
            onChange={(e) => setExcerpt(e.target.value)}
            required
            className="w-full border border-stone bg-paper p-3.5 font-sans text-sm text-charcoal focus:border-charcoal focus:outline-none"
          />
        </div>

        <div className="flex flex-wrap gap-6 pt-1">
          <label className="inline-flex items-center gap-2 font-sans text-sm text-charcoal cursor-pointer">
            <input
              type="checkbox"
              checked={macroFeatured}
              onChange={(e) => setMacroFeatured(e.target.checked)}
              className="size-4 accent-oxide"
            />
            <span>Elegível para Exibição Macro</span>
          </label>

          <label className="inline-flex items-center gap-2 font-sans text-sm text-charcoal cursor-pointer">
            <input
              type="checkbox"
              checked={commentsEnabled}
              onChange={(e) => setCommentsEnabled(e.target.checked)}
              className="size-4 accent-oxide"
            />
            <span>Habilitar comentários moderados nesta publicação</span>
          </label>
        </div>
      </div>

      {/* Construtor de blocos estruturados (`post_blocks`) */}
      <div className="space-y-4 border-t border-stone pt-6">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <h2 className="font-serif text-2xl text-charcoal">
            Blocos de conteúdo
          </h2>
          <div className="flex flex-wrap gap-2">
            {(
              [
                ["paragraph", "Parágrafo"],
                ["heading", "Subtítulo"],
                ["quote", "Citação"],
                ["interview_qa", "Pergunta & Resposta"],
                ["reference_link", "Link de referência"],
              ] as const
            ).map(([type, label]) => (
              <button
                key={type}
                type="button"
                onClick={() => addBlock(type)}
                className="inline-flex items-center gap-1 border border-stone px-2.5 py-1.5 font-tech text-[10px] tracking-[0.12em] text-charcoal uppercase hover:border-charcoal cursor-pointer"
              >
                <Plus className="size-3" aria-hidden="true" />
                <span>{label}</span>
              </button>
            ))}
          </div>
        </div>

        <div className="space-y-4">
          {blocks.map((block, index) => (
            <div
              key={block.id}
              className="border border-stone bg-surface-elevated p-5 space-y-3"
            >
              <div className="flex items-center justify-between gap-2">
                <span className="font-tech text-[10px] font-medium tracking-[0.14em] text-oxide uppercase">
                  Bloco {index + 1} · {block.block_type}
                </span>

                <button
                  type="button"
                  onClick={() => removeBlock(block.id)}
                  aria-label={`Remover bloco ${index + 1}`}
                  className="text-muted-foreground hover:text-oxide cursor-pointer"
                >
                  <Trash2 className="size-4" aria-hidden="true" />
                </button>
              </div>

              <textarea
                rows={3}
                value={block.content_text}
                onChange={(e) =>
                  updateBlock(block.id, { content_text: e.target.value })
                }
                placeholder={
                  block.block_type === "interview_qa"
                    ? "Pergunta da entrevista..."
                    : "Texto principal do bloco..."
                }
                className="w-full border border-stone bg-paper p-3 font-sans text-sm text-charcoal"
              />

              {block.block_type === "interview_qa" ||
              block.block_type === "quote" ||
              block.block_type === "reference_link" ? (
                <textarea
                  rows={2}
                  value={block.secondary_text}
                  onChange={(e) =>
                    updateBlock(block.id, { secondary_text: e.target.value })
                  }
                  placeholder={
                    block.block_type === "interview_qa"
                      ? "Resposta..."
                      : block.block_type === "quote"
                        ? "Autor / atribuição da citação"
                        : "Descrição da referência"
                  }
                  className="w-full border border-stone bg-paper p-3 font-sans text-sm text-charcoal"
                />
              ) : null}

              {block.block_type === "reference_link" ? (
                <Input
                  label="URL externa"
                  value={block.external_url}
                  onChange={(e) =>
                    updateBlock(block.id, { external_url: e.target.value })
                  }
                  placeholder="https://..."
                />
              ) : null}
            </div>
          ))}
        </div>
      </div>

      {feedback ? (
        <p
          role="status"
          className={`border p-4 font-sans text-sm ${
            feedback.ok
              ? "border-charcoal bg-spark/40 text-charcoal"
              : "border-oxide bg-oxide/10 text-oxide"
          }`}
        >
          {feedback.message}
        </p>
      ) : null}

      <Button type="submit" variant="primary" size="lg" disabled={saving}>
        {saving ? "Salvando..." : "Salvar publicação"}
      </Button>
    </form>
  );
}
