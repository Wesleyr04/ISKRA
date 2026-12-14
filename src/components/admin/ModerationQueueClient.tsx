"use client";

import * as React from "react";
import { Button } from "@/components/ui";
import {
  moderateCommentAction,
  moderateSubmissionAction,
} from "@/actions/admin.actions";
import type {
  AdminCommentRow,
  AdminSubmissionRow,
} from "@/repositories/supabase/supabase-admin.repository";

export interface ModerationQueueClientProps {
  comments: readonly AdminCommentRow[];
  submissions: readonly AdminSubmissionRow[];
}

export function ModerationQueueClient({
  comments,
  submissions,
}: ModerationQueueClientProps) {
  const [feedback, setFeedback] = React.useState<string | null>(null);

  const handleCommentDecision = async (
    id: string,
    decision: "approved" | "rejected"
  ) => {
    const res = await moderateCommentAction({ id, decision });
    setFeedback(res.message);
  };

  const handleSubmissionDecision = async (
    id: string,
    decision: "approved" | "rejected" | "archived"
  ) => {
    const res = await moderateSubmissionAction({ id, decision });
    setFeedback(res.message);
  };

  return (
    <div className="space-y-10">
      {feedback ? (
        <p
          role="status"
          className="border border-charcoal bg-spark/40 p-3 font-sans text-sm text-charcoal"
        >
          {feedback}
        </p>
      ) : null}

      <section className="space-y-4">
        <h2 className="font-serif text-3xl text-charcoal">
          Submissões comunitárias ({submissions.length})
        </h2>

        {submissions.length === 0 ? (
          <p className="border border-stone bg-surface-elevated p-5 font-sans text-sm text-muted-foreground">
            Nenhuma submissão na fila no momento. Os formulários públicos serão
            ativados na Etapa 6.
          </p>
        ) : (
          <div className="space-y-4">
            {submissions.map((sub) => (
              <article
                key={sub.id}
                className="border border-stone bg-surface-elevated p-5 space-y-3"
              >
                <div className="flex flex-wrap items-center justify-between gap-2 font-tech text-[11px] uppercase">
                  <span className="text-oxide">{sub.submission_type}</span>
                  <span className="text-muted-foreground">
                    Status: {sub.status}
                  </span>
                </div>
                <h3 className="font-serif text-2xl text-charcoal">
                  {sub.subject}
                </h3>
                <p className="font-sans text-sm text-charcoal/90">
                  {sub.message}
                </p>
                <p className="font-tech text-[11px] text-muted-foreground">
                  De: {sub.sender_name} ({sub.sender_email})
                </p>
                <div className="flex flex-wrap gap-2 pt-2">
                  <Button
                    size="sm"
                    variant="primary"
                    onClick={() => handleSubmissionDecision(sub.id, "approved")}
                  >
                    Aprovar
                  </Button>
                  <Button
                    size="sm"
                    variant="oxide"
                    onClick={() => handleSubmissionDecision(sub.id, "rejected")}
                  >
                    Rejeitar
                  </Button>
                </div>
              </article>
            ))}
          </div>
        )}
      </section>

      <section className="space-y-4">
        <h2 className="font-serif text-3xl text-charcoal">
          Comentários aguardando moderação ({comments.length})
        </h2>

        {comments.length === 0 ? (
          <p className="border border-stone bg-surface-elevated p-5 font-sans text-sm text-muted-foreground">
            Nenhum comentário pendente na fila.
          </p>
        ) : (
          <div className="space-y-4">
            {comments.map((comment) => (
              <article
                key={comment.id}
                className="border border-stone bg-surface-elevated p-5 space-y-3"
              >
                <div className="flex items-center justify-between gap-2 font-tech text-[11px] uppercase">
                  <span>{comment.author_name}</span>
                  <span className="text-oxide">{comment.status}</span>
                </div>
                <p className="font-sans text-sm text-charcoal/90">
                  {comment.body}
                </p>
                <div className="flex flex-wrap gap-2">
                  <Button
                    size="sm"
                    variant="primary"
                    onClick={() =>
                      handleCommentDecision(comment.id, "approved")
                    }
                  >
                    Aprovar comentário
                  </Button>
                  <Button
                    size="sm"
                    variant="oxide"
                    onClick={() =>
                      handleCommentDecision(comment.id, "rejected")
                    }
                  >
                    Rejeitar
                  </Button>
                </div>
              </article>
            ))}
          </div>
        )}
      </section>
    </div>
  );
}
