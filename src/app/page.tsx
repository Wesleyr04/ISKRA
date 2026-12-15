import { SiteShell } from "@/components/layout";
import { IskraDarkFeed } from "@/components/feed/IskraDarkFeed";
import { getDarkFeedData } from "@/data/dark-feed";

export default function HomePage() {
  const data = getDarkFeedData();

  return (
    <SiteShell>
      <IskraDarkFeed data={data} />
    </SiteShell>
  );
}
