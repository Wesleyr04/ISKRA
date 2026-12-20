import { connection, NextResponse } from "next/server";
import { listPublicNeighborhoods } from "@/services/circulation.service";

export async function GET() {
  await connection();
  try {
    const { source, neighborhoods } = await listPublicNeighborhoods();
    return NextResponse.json(
      { source, neighborhoods },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch {
    return NextResponse.json(
      {
        error: "NEIGHBORHOODS_LOAD_FAILED",
        message: "Não foi possível carregar os territórios ativos.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
