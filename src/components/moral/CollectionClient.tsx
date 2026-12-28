"use client";

import * as React from "react";
import Link from "next/link";
import { BookmarkCheck, BookmarkX, Eye, EyeOff, LogOut, MapPin } from "lucide-react";
import type { ParticipantCollectionDTO } from "@/domain/types/moral";
import { formatArtworkLocation } from "@/lib/circulation/location-format";

export interface CollectionClientProps {
  readonly initialCollection: ParticipantCollectionDTO | null;
}

export function CollectionClient({ initialCollection }: CollectionClientProps) {
  const [collection, setCollection] =
    React.useState<ParticipantCollectionDTO | null>(initialCollection);
  const [vulgo, setVulgo] = React.useState("");
  const [pin, setPin] = React.useState("");
  const [showPin, setShowPin] = React.useState(false);
  const [busy, setBusy] = React.useState(false);
  const [removingId, setRemovingId] = React.useState<string | null>(null);
  const [errorMessage, setErrorMessage] = React.useState<string | null>(null);

  const handleRemoveFromCollection = async (artworkId: string) => {
    if (removingId) return;
    setErrorMessage(null);
    setRemovingId(artworkId);
    try {
      const res = await fetch(
        `/api/collection?artwork_id=${encodeURIComponent(artworkId)}`,
        {
          method: "DELETE",
          cache: "no-store",
        }
      );
      const data = (await res.json().catch(() => null)) as {
        ok?: boolean;
        message?: string;
      } | null;
      if (!res.ok || !data?.ok) {
        throw new Error(
          data?.message ?? "Não foi possível remover a obra da sua Coleção."
        );
      }
      setCollection((prev) => {
        if (!prev) return null;
        const nextItems = prev.items.filter((i) => i.artwork_id !== artworkId);
        return {
          ...prev,
          total_items: nextItems.length,
          items: nextItems,
        };
      });
    } catch (err) {
      setErrorMessage(
        err instanceof Error
          ? err.message
          : "Não foi possível remover a obra da sua Coleção."
      );
    } finally {
      setRemovingId(null);
    }
  };

  const handleLogin = async (e: React.FormEvent) => {
    e.preventDefault();
    if (busy) return;
    setErrorMessage(null);
    setBusy(true);
    try {
      const authRes = await fetch("/api/participants/session", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        cache: "no-store",
        body: JSON.stringify({ vulgo: vulgo.trim(), pin }),
      });

      const authData = (await authRes.json().catch(() => null)) as {
        ok?: boolean;
        message?: string;
      } | null;

      if (!authRes.ok || !authData?.ok) {
        throw new Error(
          authData?.message ?? "Vulgo não encontrado ou PIN incorreto."
        );
      }

      const colRes = await fetch("/api/collection", { cache: "no-store" });
      const colData = (await colRes.json().catch(() => null)) as
        | ({ ok: true } & ParticipantCollectionDTO)
        | { ok?: false; message?: string }
        | null;

      if (!colRes.ok || !colData?.ok) {
        throw new Error(
          (colData && "message" in colData && colData.message) ||
            "Não foi possível carregar sua Coleção."
        );
      }

      setCollection({
        participant: colData.participant,
        total_items: colData.total_items,
        items: colData.items,
      });
      setPin("");
    } catch (err) {
      setErrorMessage(
        err instanceof Error
          ? err.message
          : "Não foi possível acessar sua Coleção agora."
      );
    } finally {
      setBusy(false);
    }
  };

  const handleLogout = async () => {
    setBusy(true);
    try {
      await fetch("/api/participants/session", {
        method: "DELETE",
        cache: "no-store",
      });
      setCollection(null);
      setVulgo("");
      setPin("");
    } finally {
      setBusy(false);
    }
  };

  if (!collection) {
    return (
      <section className="mx-auto max-w-md rounded-2xl border border-white/15 bg-[#111113] p-6 sm:p-8 space-y-6">
        <div className="space-y-2">
          <p className="font-mono text-[10px] tracking-[0.2em] text-[#ff4d2e] uppercase">
            Espaço Privado · Vulgo + PIN
          </p>
          <h1 className="font-serif text-3xl text-[#F5F5F7]">
            Acessar minha Coleção
          </h1>
          <p className="text-xs leading-relaxed text-[#8E8E93]">
            Sua Coleção pessoal reúne as obras que você salvou diretamente pelo
            botão de marcador, preservando imagem limpa, descrição, materiais e
            ficha técnica.
          </p>
        </div>

        <form onSubmit={handleLogin} className="space-y-4">
          <label className="block space-y-1.5 text-xs">
            <span className="block font-medium text-[#F5F5F7]">Seu vulgo *</span>
            <input
              type="text"
              required
              minLength={2}
              maxLength={40}
              value={vulgo}
              onChange={(e) => setVulgo(e.target.value)}
              placeholder="Ex.: Kroma, Sombra"
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3.5 py-2.5 text-sm text-[#F5F5F7] focus:border-white focus:outline-none"
            />
          </label>

          <label className="block space-y-1.5 text-xs">
            <span className="block font-medium text-[#F5F5F7]">Seu PIN *</span>
            <div className="relative">
              <input
                type={showPin ? "text" : "password"}
                required
                minLength={4}
                maxLength={12}
                autoComplete="off"
                value={pin}
                onChange={(e) => setPin(e.target.value)}
                placeholder="4 a 12 caracteres"
                className="w-full rounded-lg border border-white/15 bg-[#09090B] py-2.5 pr-10 pl-3.5 font-mono text-sm text-[#F5F5F7] focus:border-white focus:outline-none"
              />
              <button
                type="button"
                aria-label={showPin ? "Ocultar PIN" : "Mostrar PIN"}
                onClick={() => setShowPin((v) => !v)}
                className="absolute top-1/2 right-3 -translate-y-1/2 text-[#8E8E93] hover:text-[#F5F5F7] cursor-pointer"
              >
                {showPin ? (
                  <EyeOff className="size-4" aria-hidden="true" />
                ) : (
                  <Eye className="size-4" aria-hidden="true" />
                )}
              </button>
            </div>
          </label>

          {errorMessage ? (
            <p
              role="alert"
              className="rounded-lg border border-[#ff4d2e]/40 bg-[#ff4d2e]/10 px-3 py-2 text-xs text-[#F5F5F7]"
            >
              {errorMessage}
            </p>
          ) : null}

          <button
            type="submit"
            disabled={busy}
            className="w-full rounded-lg bg-white px-4 py-2.5 font-mono text-xs font-medium tracking-[0.14em] text-[#09090B] uppercase transition-opacity hover:opacity-90 disabled:opacity-50 cursor-pointer"
          >
            {busy ? "Verificando..." : "Entrar na Coleção"}
          </button>
        </form>

        <p className="border-t border-white/[0.08] pt-4 text-center text-xs text-[#8E8E93]">
          Ainda não tem vulgo?{" "}
          <Link
            href="/enviar"
            className="font-mono text-[#F5F5F7] underline underline-offset-4"
          >
            Publique sua primeira obra
          </Link>
        </p>
      </section>
    );
  }

  return (
    <div className="space-y-8">
      <header className="flex flex-wrap items-end justify-between gap-4 border-b border-white/10 pb-6">
        <div className="space-y-2">
          <p className="inline-flex items-center gap-2 font-mono text-[11px] tracking-[0.2em] text-[#ff4d2e] uppercase">
            <BookmarkCheck className="size-3.5" aria-hidden="true" />
            <span>Coleção Privada · {collection.participant.vulgo}</span>
          </p>
          <h1 className="font-serif text-4xl tracking-tight text-[#F5F5F7] sm:text-5xl">
            Obras na sua Coleção
          </h1>
          <p className="font-mono text-xs text-[#8E8E93]">
            {collection.total_items}{" "}
            {collection.total_items === 1 ? "obra salva" : "obras salvas"} ·
            curadoria pessoal independente de alfinetes e Moral
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-3">
          <Link
            href={`/vulgo/${collection.participant.vulgo_slug}`}
            className="rounded-lg border border-white/15 bg-[#111113] px-3.5 py-2 font-mono text-[11px] text-[#F5F5F7] uppercase hover:border-white/40"
          >
            Ver meu perfil
          </Link>
          <button
            type="button"
            disabled={busy}
            onClick={handleLogout}
            className="inline-flex items-center gap-1.5 rounded-lg border border-white/15 bg-[#16161A] px-3.5 py-2 font-mono text-[11px] text-[#8E8E93] uppercase hover:text-[#F5F5F7] cursor-pointer"
          >
            <LogOut className="size-3.5" aria-hidden="true" />
            <span>Sair</span>
          </button>
        </div>
      </header>

      {collection.items.length === 0 ? (
        <section className="rounded-2xl border border-white/10 bg-[#111113] p-8 space-y-3">
          <p className="font-serif text-2xl text-[#F5F5F7]">
            Sua Coleção ainda está vazia
          </p>
          <p className="max-w-lg text-sm leading-relaxed text-[#8E8E93]">
            Clique em <strong>Salvar na coleção</strong> em qualquer obra
            publicada para guardá-la aqui com imagem limpa e ficha técnica.
          </p>
          <div className="pt-2">
            <Link
              href="/obras"
              className="inline-flex items-center rounded-lg bg-white px-4 py-2 font-mono text-xs font-medium text-[#09090B] uppercase"
            >
              Explorar obras
            </Link>
          </div>
        </section>
      ) : (
        <div className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
          {collection.items.map((item) => (
            <article
              key={item.entry_id}
              className="flex flex-col overflow-hidden rounded-2xl border border-white/10 bg-[#111113]"
            >
              <Link
                href={`/obra/${item.slug}`}
                className="relative block aspect-[4/5] w-full overflow-hidden bg-black"
              >
                {item.original_image_url ? (
                  // eslint-disable-next-line @next/next/no-img-element
                  <img
                    src={item.original_image_url}
                    alt={`${item.title} — imagem original`}
                    className="h-full w-full object-cover transition-transform duration-300 hover:scale-[1.02]"
                  />
                ) : null}
              </Link>

              <div className="flex flex-1 flex-col justify-between gap-4 p-5">
                <div className="space-y-2.5">
                  <div className="flex flex-wrap items-center justify-between gap-2">
                    <Link
                      href={`/vulgo/${item.artist.vulgo_slug}`}
                      className="inline-flex items-center gap-1.5 font-mono text-[11px] text-[#F5F5F7]/85 hover:text-[#ff4d2e]"
                    >
                      <span
                        aria-hidden="true"
                        className="size-2 rounded-full"
                        style={{ backgroundColor: item.artist.accent_color }}
                      />
                      <span>{item.artist.vulgo}</span>
                    </Link>
                  </div>

                  <Link href={`/obra/${item.slug}`} className="block">
                    <h2 className="font-serif text-2xl text-[#F5F5F7] hover:underline underline-offset-4">
                      {item.title}
                    </h2>
                  </Link>

                  <p className="inline-flex items-center gap-1.5 font-mono text-[11px] text-[#8E8E93]">
                    <MapPin className="size-3" aria-hidden="true" />
                    <span>
                      {formatArtworkLocation({
                        neighborhoodName: item.territory.neighborhood_name,
                        cityName: item.territory.city_name,
                        stateCode: item.territory.state_code,
                        includeState: true,
                      })}
                    </span>
                  </p>

                  {item.description ? (
                    <p className="line-clamp-3 text-xs leading-relaxed text-[#F5F5F7]/75">
                      {item.description}
                    </p>
                  ) : null}

                  {item.materials ? (
                    <p className="font-mono text-[11px] text-[#8E8E93]">
                      <strong className="text-[#F5F5F7]/80">Materiais:</strong>{" "}
                      {item.materials}
                    </p>
                  ) : null}

                  {item.technical_sheet &&
                  Object.values(item.technical_sheet).some(Boolean) ? (
                    <dl className="space-y-1 border-t border-white/[0.06] pt-2 text-[11px] text-[#8E8E93]">
                      {item.technical_sheet.technique ? (
                        <div>
                          <dt className="inline font-mono">Técnica: </dt>
                          <dd className="inline text-[#F5F5F7]/85">
                            {item.technical_sheet.technique}
                          </dd>
                        </div>
                      ) : null}
                      {item.technical_sheet.dimensions ? (
                        <div>
                          <dt className="inline font-mono">Dimensões: </dt>
                          <dd className="inline text-[#F5F5F7]/85">
                            {item.technical_sheet.dimensions}
                          </dd>
                        </div>
                      ) : null}
                      {item.technical_sheet.year ? (
                        <div>
                          <dt className="inline font-mono">Ano: </dt>
                          <dd className="inline text-[#F5F5F7]/85">
                            {item.technical_sheet.year}
                          </dd>
                        </div>
                      ) : null}
                    </dl>
                  ) : null}
                </div>

                <div className="flex items-center justify-between gap-3 border-t border-white/[0.06] pt-3">
                  <Link
                    href={`/obra/${item.slug}`}
                    className="font-mono text-[11px] tracking-[0.12em] text-[#F5F5F7] uppercase underline underline-offset-4 hover:text-[#ff4d2e]"
                  >
                    Abrir obra →
                  </Link>
                  <button
                    type="button"
                    disabled={removingId === item.artwork_id}
                    onClick={() => void handleRemoveFromCollection(item.artwork_id)}
                    className="inline-flex items-center gap-1 font-mono text-[10px] text-[#8E8E93] uppercase hover:text-[#ff4d2e] disabled:opacity-50 cursor-pointer"
                  >
                    <BookmarkX className="size-3.5" aria-hidden="true" />
                    <span>
                      {removingId === item.artwork_id
                        ? "Removendo..."
                        : "Remover"}
                    </span>
                  </button>
                </div>
              </div>
            </article>
          ))}
        </div>
      )}
    </div>
  );
}
