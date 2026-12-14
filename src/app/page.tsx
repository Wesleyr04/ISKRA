import { SiteShell } from "@/components/layout";
import { HomeFeedStream } from "@/components/editorial/HomeFeedStream";
import { editorialService } from "@/services/editorial.service";

export default function HomePage() {
  const { feedPosts, macroHighlights, editorialNotes } =
    editorialService.getHomepageData();

  return (
    <SiteShell>
      {/*
        Hierarquia oficial ISKRA (Seção 4.2):
        1. Feed editorial — protagonista imediato em UMA ÚNICA COLUNA PRINCIPAL.
        2. Exibição macro — janela visual panorâmica de presença real (Carvão + Faísca).
        3. Notas editoriais (`editorial_notes`) — área complementar menor com respiro na lateral.
      */}
      <HomeFeedStream
        posts={feedPosts}
        macroHighlights={macroHighlights}
        editorialNotes={editorialNotes}
      />
    </SiteShell>
  );
}
