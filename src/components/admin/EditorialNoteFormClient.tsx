"use client";

import * as React from "react";
import { Button } from "@/components/ui";
import {
  EDITORIAL_NOTE_KIND_LABELS,
  type EditorialNoteKind,
} from "@/domain/types/iskra";
import { createEditorialNoteAction } from "@/actions/admin.actions";

export function EditorialNoteFormClient() {
  const [noteKind, setNoteKind] = React.useState<EditorialNoteKind>("observation");
  const [status, setStatus] = React.useState<"draft" | "published">("published");
  const [body, setBody] = React.useState("");
  const [feedback, setFeedback] = React.useState<string | null>(null);
  const [saving, setSaving] = React.useState(false);

  const handleSubmit = async (event: React.FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setSaving(true);
    setFeedback(null);
    try {
      const res = await createEditorialNoteAction({
        body,
        note_kind: noteKind,
        status,
      });
      setFeedback(res.message);
      if (res.ok) setBody("");
    } finally {
      setSaving(false);
    }
  };

  return (
    <form
      onSubmit={handleSubmit}
      className="space-y-4 border border-stone bg-surface-elevated p-6"
    >
      <h2 className="font-serif text-2xl text-charcoal">
        Nova nota editorial (área complementar)
      </h2>

      <div className="grid gap-4 sm:grid-cols-2">
        <select
          aria-label="Tipo de nota editorial"
          value={noteKind}
          onChange={(e) => setNoteKind(e.target.value as EditorialNoteKind)}
          className="h-11 border border-stone bg-paper px-3 font-sans text-sm text-charcoal"
        >
          {(Object.keys(EDITORIAL_NOTE_KIND_LABELS) as EditorialNoteKind[]).map(
            (key) => (
              <option key={key} value={key}>
                {EDITORIAL_NOTE_KIND_LABELS[key]}
              </option>
            )
          )}
        </select>

        <select
          aria-label="Status da nota editorial"
          value={status}
          onChange={(e) => setStatus(e.target.value as "draft" | "published")}
          className="h-11 border border-stone bg-paper px-3 font-sans text-sm text-charcoal"
        >
          <option value="published">Publicar na homepage</option>
          <option value="draft">Salvar como rascunho</option>
        </select>
      </div>

      <textarea
        rows={3}
        value={body}
        onChange={(e) => setBody(e.target.value)}
        placeholder="Registro breve, reflexão, recomendação ou observação de ateliê..."
        maxLength={600}
        required
        className="w-full border border-stone bg-paper p-3.5 font-sans text-sm text-charcoal"
      />

      {feedback ? (
        <p role="status" className="font-sans text-sm text-oxide">
          {feedback}
        </p>
      ) : null}

      <Button type="submit" variant="primary" disabled={saving}>
        {saving ? "Registrando..." : "Salvar nota editorial"}
      </Button>
    </form>
  );
}
