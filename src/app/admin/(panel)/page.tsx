import Link from "next/link";
import { Badge, Divider } from "@/components/ui";
import { adminService } from "@/services/admin.service";

export default async function AdminDashboardPage() {
  const { dataSource, metrics } = await adminService.getDashboardOverview();

  const cards = [
    { label: "Publicações ativas", value: metrics.publishedPosts, href: "/admin/publicacoes" },
    { label: "Rascunhos", value: metrics.draftPosts, href: "/admin/publicacoes" },
    { label: "Agendadas", value: metrics.scheduledPosts, href: "/admin/publicacoes" },
    { label: "Notas editoriais", value: metrics.editorialNotes, href: "/admin/notas" },
    { label: "Obras cadastradas", value: metrics.artworks, href: "/galeria" },
    { label: "Artistas & Projetos", value: metrics.artists + metrics.projects, href: "/admin/artistas" },
    { label: "Submissões pendentes", value: metrics.pendingSubmissions, href: "/admin/moderacao" },
    { label: "Comentários pendentes", value: metrics.pendingComments, href: "/admin/moderacao" },
  ];

  return (
    <div className="space-y-10">
      <header className="flex flex-wrap items-end justify-between gap-4 border-b border-charcoal/25 pb-6">
        <div>
          <p className="type-meta text-oxide">Painel Administrativo ISKRA</p>
          <h1 className="mt-1 font-serif text-4xl text-charcoal">Dashboard</h1>
        </div>

        <div className="flex items-center gap-3">
          <Badge variant={dataSource === "supabase" ? "dark" : "oxide"}>
            {dataSource === "supabase"
              ? "Supabase conectado"
              : "Aguardando Supabase exclusivo"}
          </Badge>
          <Link
            href="/admin/publicacoes/nova"
            className="border border-charcoal bg-charcoal px-4 py-2 font-tech text-[11px] font-medium tracking-[0.14em] text-spark uppercase transition-colors hover:bg-oxide hover:border-oxide hover:text-paper"
          >
            + Nova publicação
          </Link>
        </div>
      </header>

      <section aria-label="Resumo operacional" className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        {cards.map((card) => (
          <Link
            key={card.label}
            href={card.href}
            className="border border-stone bg-surface-elevated p-5 transition-colors hover:border-charcoal"
          >
            <p className="font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
              {card.label}
            </p>
            <p className="mt-3 font-serif text-4xl text-charcoal tabular-nums">
              {card.value}
            </p>
          </Link>
        ))}
      </section>

      <section className="space-y-4">
        <Divider label="Ações rápidas" />
        <div className="flex flex-wrap gap-3">
          <Link
            href="/admin/publicacoes/nova"
            className="border border-charcoal px-4 py-2.5 font-tech text-[11px] tracking-[0.14em] text-charcoal uppercase hover:bg-charcoal hover:text-paper"
          >
            Criar publicação editorial
          </Link>
          <Link
            href="/admin/notas"
            className="border border-stone px-4 py-2.5 font-tech text-[11px] tracking-[0.14em] text-charcoal uppercase hover:border-charcoal"
          >
            Registrar nota editorial
          </Link>
          <Link
            href="/admin/moderacao"
            className="border border-stone px-4 py-2.5 font-tech text-[11px] tracking-[0.14em] text-charcoal uppercase hover:border-charcoal"
          >
            Abrir fila de moderação
          </Link>
        </div>
      </section>
    </div>
  );
}
