import Link from "next/link";
import { PostEditorClient } from "@/components/admin/PostEditorClient";

export default function AdminNewPostPage() {
  return (
    <div className="space-y-8">
      <header className="space-y-2 border-b border-charcoal/25 pb-6">
        <Link
          href="/admin/publicacoes"
          className="font-tech text-[11px] tracking-[0.14em] text-muted-foreground uppercase hover:text-charcoal"
        >
          ← Voltar para publicações
        </Link>
        <h1 className="font-serif text-4xl text-charcoal">Nova publicação</h1>
      </header>

      <PostEditorClient />
    </div>
  );
}
