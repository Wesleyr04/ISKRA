import { EditorialNoteFormClient } from "@/components/admin/EditorialNoteFormClient";
import { adminService } from "@/services/admin.service";

export default async function AdminEditorialNotesPage() {
  const { notes } = await adminService.getEditorialNotesForAdmin();

  return (
    <div className="space-y-10">
      <header className="border-b border-charcoal/25 pb-6">
        <p className="type-meta text-oxide">Estrutura separada · editorial_notes</p>
        <h1 className="mt-1 font-serif text-4xl text-charcoal">
          Notas Editoriais ({notes.length})
        </h1>
      </header>

      <EditorialNoteFormClient />

      <div className="divide-y divide-stone border border-stone bg-surface-elevated">
        {notes.map((note) => (
          <article key={note.id} className="p-5 space-y-2">
            <div className="flex items-center justify-between gap-2 font-tech text-[10px] tracking-[0.14em] uppercase">
              <span className="text-oxide">{note.note_kind}</span>
              <span className="text-muted-foreground">{note.status}</span>
            </div>
            <p className="font-sans text-sm text-charcoal">{note.body}</p>
          </article>
        ))}
      </div>
    </div>
  );
}
