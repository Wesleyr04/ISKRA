import { redirect } from "next/navigation";
import { Badge } from "@/components/ui";
import { getCurrentStaffSession } from "@/services/auth.service";
import { createSupabaseServerClient } from "@/lib/supabase/server";
import { isPaguezyConfigured } from "@/services/payment/paguezy.provider";
import { formatPriceBRLFromCents } from "@/lib/formatters";

interface OrderRow {
  readonly id: string;
  readonly order_number: string;
  readonly customer_name: string;
  readonly status: string;
  readonly fulfillment_status: string;
  readonly total_cents: number;
  readonly tracking_code: string | null;
  readonly created_at: string;
}

export default async function AdminOrdersPage() {
  const session = await getCurrentStaffSession();
  if (!session.user || session.user.role !== "admin") {
    redirect("/admin");
  }

  const supabase = await createSupabaseServerClient();
  let orders: OrderRow[] = [];

  if (supabase) {
    const { data } = await supabase
      .from("orders")
      .select(
        "id, order_number, customer_name, status, fulfillment_status, total_cents, tracking_code, created_at"
      )
      .order("created_at", { ascending: false })
      .limit(50);

    orders = (data ?? []) as OrderRow[];
  }

  return (
    <div className="space-y-8">
      <header className="flex flex-wrap items-end justify-between gap-4 border-b border-charcoal/25 pb-6">
        <div>
          <p className="type-meta text-oxide">
            Gestão Comercial · Restrito a Admin
          </p>
          <h1 className="mt-1 font-serif text-4xl text-charcoal">
            Pedidos &amp; Expedição
          </h1>
        </div>

        <Badge variant={isPaguezyConfigured() ? "dark" : "oxide"}>
          {isPaguezyConfigured()
            ? "Paguezy configurado"
            : "Paguezy sandbox pendente (.env.local)"}
        </Badge>
      </header>

      {orders.length === 0 ? (
        <div className="border border-stone bg-surface-elevated p-8 font-sans text-sm text-muted-foreground">
          Nenhum pedido registrado até o momento. Os pedidos criados após a
          configuração do Supabase exclusivo e do Paguezy sandbox aparecerão
          aqui com controle de expedição, rastreio e cancelamento.
        </div>
      ) : (
        <div className="overflow-x-auto border border-stone bg-surface-elevated">
          <table className="w-full text-left text-sm">
            <thead className="border-b border-stone bg-surface font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
              <tr>
                <th className="px-4 py-3">Pedido</th>
                <th className="px-4 py-3">Comprador</th>
                <th className="px-4 py-3">Pagamento</th>
                <th className="px-4 py-3">Expedição</th>
                <th className="px-4 py-3">Total</th>
                <th className="px-4 py-3">Rastreio</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-stone/60">
              {orders.map((order) => (
                <tr key={order.id}>
                  <td className="px-4 py-3.5 font-tech text-xs">
                    {order.order_number}
                  </td>
                  <td className="px-4 py-3.5 font-sans">
                    {order.customer_name}
                  </td>
                  <td className="px-4 py-3.5">
                    <Badge variant={order.status === "paid" ? "spark" : "default"}>
                      {order.status}
                    </Badge>
                  </td>
                  <td className="px-4 py-3.5 font-tech text-[11px] uppercase">
                    {order.fulfillment_status}
                  </td>
                  <td className="px-4 py-3.5 font-tech text-xs tabular-nums">
                    {formatPriceBRLFromCents(order.total_cents)}
                  </td>
                  <td className="px-4 py-3.5 font-tech text-xs text-muted-foreground">
                    {order.tracking_code ?? "—"}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </div>
  );
}
