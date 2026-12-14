import { Divider } from "@/components/ui";
import { adminService } from "@/services/admin.service";

export default async function AdminArtistsProjectsPage() {
  const { artists, projects } =
    await adminService.getArtistsAndProjectsForAdmin();

  return (
    <div className="space-y-10">
      <header className="border-b border-charcoal/25 pb-6">
        <p className="type-meta text-oxide">Universo Cultural</p>
        <h1 className="mt-1 font-serif text-4xl text-charcoal">
          Artistas &amp; Projetos
        </h1>
      </header>

      <section className="space-y-4">
        <Divider label={`Artistas (${artists.length})`} />
        <div className="grid gap-4 md:grid-cols-2">
          {artists.map((artist) => (
            <div
              key={artist.id}
              className="border border-stone bg-surface-elevated p-5 space-y-1.5"
            >
              <p className="type-meta text-oxide">{artist.discipline}</p>
              <h2 className="font-serif text-2xl text-charcoal">
                {artist.name}
              </h2>
              <p className="font-sans text-xs text-muted-foreground">
                {artist.location ?? "Localização não informada"} ·{" "}
                {artist.is_published ? "Publicado" : "Rascunho"}
              </p>
            </div>
          ))}
        </div>
      </section>

      <section className="space-y-4">
        <Divider label={`Projetos (${projects.length})`} />
        <div className="grid gap-4 md:grid-cols-2">
          {projects.map((project) => (
            <div
              key={project.id}
              className="border border-stone bg-surface-elevated p-5 space-y-1.5"
            >
              <p className="type-meta text-muted-foreground">
                {project.year ?? "—"} · {project.discipline ?? "Projeto"}
              </p>
              <h2 className="font-serif text-2xl text-charcoal">
                {project.title}
              </h2>
              <p className="font-sans text-xs text-muted-foreground">
                {project.is_published ? "Publicado" : "Rascunho"}
              </p>
            </div>
          ))}
        </div>
      </section>
    </div>
  );
}
