import { ModerationQueueClient } from "@/components/admin/ModerationQueueClient";
import { adminService } from "@/services/admin.service";

export default async function AdminModerationPage() {
  const { comments, submissions } =
    await adminService.getModerationQueuesForAdmin();

  return (
    <div className="space-y-8">
      <header className="border-b border-charcoal/25 pb-6">
        <p className="type-meta text-oxide">Comunidade &amp; Curadoria</p>
        <h1 className="mt-1 font-serif text-4xl text-charcoal">
          Fila de Moderação
        </h1>
      </header>

      <ModerationQueueClient comments={comments} submissions={submissions} />
    </div>
  );
}
