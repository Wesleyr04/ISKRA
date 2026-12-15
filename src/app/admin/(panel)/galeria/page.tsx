import { redirect } from "next/navigation";
import { Badge, Divider } from "@/components/ui";
import { getCurrentStaffSession } from "@/services/auth.service";
import { galleryService } from "@/services/gallery.service";
import { formatPriceBRLFromCents } from "@/lib/formatters";

export default async function AdminGalleryPage() {
  const session = await getCurrentStaffSession();
  if (!session.user || session.user.role !== "admin") {
    redirect("/admin");
  }

  const { collections, artworks } = galleryService.getCatalog();

  return (
    <div className="space-y-10">
      <header className="border-b border-charcoal/25 pb-6">
        <p className="type-meta text-oxide">Gestão Comercial · Restrito a Admin</p>
        <h1 className="mt-1 font-serif text-4xl text-charcoal">
          Galeria, Variantes &amp; Estoque
        </h1>
      </header>

      <section className="space-y-4">
        <Divider label={`Coleções (${collections.length})`} />
        <div className="grid gap-4 md:grid-cols-2">
          {collections.map((col) => (
            <div
              key={col.id}
              className="border border-stone bg-surface-elevated p-5 space-y-1.5"
            >
              <p className="type-meta text-oxide">{col.year}</p>
              <h2 className="font-serif text-2xl text-charcoal">{col.title}</h2>
              <p className="font-sans text-xs text-muted-foreground">
                {col.description}
              </p>
            </div>
          ))}
        </div>
      </section>

      <section className="space-y-4">
        <Divider label={`Obras & Variantes (${artworks.length})`} />
        <div className="overflow-x-auto border border-stone bg-surface-elevated">
          <table className="w-full text-left text-sm">
            <thead className="border-b border-stone bg-surface font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
              <tr>
                <th className="px-4 py-3">Obra</th>
                <th className="px-4 py-3">Edição</th>
                <th className="px-4 py-3">Variantes</th>
                <th className="px-4 py-3">Estoque total</th>
                <th className="px-4 py-3">Disponibilidade</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-stone/60">
              {artworks.map((artwork) => {
                const totalStock = artwork.variants.reduce(
                  (sum, v) => sum + v.stock_quantity,
                  0
                );
                const minPrice = galleryService.getStartingPriceCents(artwork);
                return (
                  <tr key={artwork.id}>
                    <td className="px-4 py-3.5">
                      <p className="font-serif text-lg text-charcoal">
                        {artwork.title}
                      </p>
                      <p className="font-tech text-[10px] text-muted-foreground uppercase">
                        {artwork.year} ·{" "}
                        {minPrice !== null
                          ? formatPriceBRLFromCents(minPrice)
                          : "—"}
                      </p>
                    </td>
                    <td className="px-4 py-3.5 font-tech text-[11px] uppercase">
                      {artwork.edition_type}
                      {artwork.edition_total ? ` (${artwork.edition_total})` : ""}
                    </td>
                    <td className="px-4 py-3.5 font-tech text-xs">
                      {artwork.variants.length}
                    </td>
                    <td className="px-4 py-3.5 font-tech text-xs tabular-nums">
                      {totalStock}
                    </td>
                    <td className="px-4 py-3.5">
                      <Badge variant={artwork.is_available ? "spark" : "default"}>
                        {artwork.is_available ? "Disponível" : "Acervo"}
                      </Badge>
                    </td>
                  </tr>
                );
              })}
            </tbody>
          </table>
        </div>
      </section>
    </div>
  );
}
