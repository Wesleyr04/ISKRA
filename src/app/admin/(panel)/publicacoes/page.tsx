import Link from "next/link";
import { Badge } from "@/components/ui";
import { POST_FORMAT_LABELS, type PostFormat } from "@/domain/types/iskra";
import { adminService } from "@/services/admin.service";

export default async function AdminPostsPage() {
  const { posts } = await adminService.getPostsForAdmin();

  return (
    <div className="space-y-8">
      <header className="flex flex-wrap items-end justify-between gap-4 border-b border-charcoal/25 pb-6">
        <div>
          <p className="type-meta text-oxide">Gerenciamento Editorial</p>
          <h1 className="mt-1 font-serif text-4xl text-charcoal">
            Publicações ({posts.length})
          </h1>
        </div>

        <Link
          href="/admin/publicacoes/nova"
          className="border border-charcoal bg-charcoal px-4 py-2.5 font-tech text-[11px] font-medium tracking-[0.14em] text-spark uppercase hover:bg-oxide hover:border-oxide hover:text-paper"
        >
          + Nova publicação
        </Link>
      </header>

      <div className="overflow-x-auto border border-stone bg-surface-elevated">
        <table className="w-full text-left text-sm">
          <thead className="border-b border-stone bg-surface font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
            <tr>
              <th className="px-4 py-3">Título</th>
              <th className="px-4 py-3">Formato</th>
              <th className="px-4 py-3">Status</th>
              <th className="px-4 py-3">Comentários</th>
              <th className="px-4 py-3">Ação</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-stone/60">
            {posts.map((post) => (
              <tr key={post.id} className="hover:bg-surface/50">
                <td className="px-4 py-3.5 font-serif text-lg text-charcoal">
                  {post.title}
                </td>
                <td className="px-4 py-3.5">
                  <Badge variant="default">
                    {POST_FORMAT_LABELS[post.format as PostFormat] ?? post.format}
                  </Badge>
                </td>
                <td className="px-4 py-3.5 font-tech text-[11px] uppercase">
                  {post.status}
                </td>
                <td className="px-4 py-3.5 font-tech text-[11px] text-muted-foreground uppercase">
                  {post.comments_enabled ? "Habilitados" : "Desativados"}
                </td>
                <td className="px-4 py-3.5">
                  <Link
                    href={`/publicacoes/${post.slug}`}
                    className="font-tech text-[11px] tracking-[0.12em] text-oxide uppercase hover:underline"
                  >
                    Visualizar →
                  </Link>
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
}
