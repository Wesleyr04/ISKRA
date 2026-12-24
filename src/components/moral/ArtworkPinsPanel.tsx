"use client";

import * as React from "react";
import Link from "next/link";
import { Eye, EyeOff, Layers, Pin, PinOff } from "lucide-react";
import type {
  ArtworkPinPlacement,
  ArtworkPinsStateDTO,
  ArtworkPinStyle,
} from "@/domain/types/moral";

export interface ArtworkPinsPanelProps {
  readonly artworkId: string;
  readonly state: ArtworkPinsStateDTO;
  readonly showPinsLayer: boolean;
  readonly onTogglePinsLayer: () => void;
  readonly isComposing: boolean;
  readonly draftPlacement: ArtworkPinPlacement;
  readonly onOpenComposer: () => void;
  readonly onCloseComposer: () => void;
  readonly onChangeDraft: (next: ArtworkPinPlacement) => void;
  readonly onStateUpdated: (nextState: ArtworkPinsStateDTO) => void;
}

const PIN_STYLES: ReadonlyArray<{
  readonly value: ArtworkPinStyle;
  readonly label: string;
}> = [
  { value: "stamp", label: "Selo" },
  { value: "tape", label: "Fita" },
  { value: "tag", label: "Etiqueta" },
  { value: "cover", label: "Cobertura" },
];

export function ArtworkPinsPanel({
  artworkId,
  state,
  showPinsLayer,
  onTogglePinsLayer,
  isComposing,
  draftPlacement,
  onOpenComposer,
  onCloseComposer,
  onChangeDraft,
  onStateUpdated,
}: ArtworkPinsPanelProps) {
  const [vulgo, setVulgo] = React.useState("");
  const [pin, setPin] = React.useState("");
  const [showPin, setShowPin] = React.useState(false);
  const [busy, setBusy] = React.useState(false);
  const [errorMessage, setErrorMessage] = React.useState<string | null>(null);
  const [successMessage, setSuccessMessage] = React.useState<string | null>(null);
  const submittingRef = React.useRef(false);

  const handleSubmitPin = async (e: React.FormEvent) => {
    e.preventDefault();
    if (submittingRef.current) return;
    setErrorMessage(null);
    setSuccessMessage(null);

    if (!state.viewer_authenticated) {
      if (vulgo.trim().length < 2 || pin.trim().length < 4) {
        setErrorMessage("Informe seu vulgo e seu PIN para alfinetar esta obra.");
        return;
      }
    }

    submittingRef.current = true;
    setBusy(true);
    try {
      const payload: Record<string, unknown> = {
        placement: draftPlacement,
      };
      if (!state.viewer_authenticated) {
        payload.vulgo = vulgo.trim();
        payload.pin = pin;
      }

      const res = await fetch(`/api/artworks/${encodeURIComponent(artworkId)}/pins`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        cache: "no-store",
        body: JSON.stringify(payload),
      });

      const data = (await res.json().catch(() => null)) as {
        ok?: boolean;
        message?: string;
        pin?: { is_first_pin?: boolean };
        state?: ArtworkPinsStateDTO;
      } | null;

      if (!res.ok || !data?.ok || !data.state) {
        throw new Error(
          data?.message ?? "Não foi possível registrar seu alfinete agora."
        );
      }

      onStateUpdated(data.state);
      onCloseComposer();
      setPin("");
      setSuccessMessage(
        data.pin?.is_first_pin
          ? "Alfinete fixado! Obra adicionada à sua Coleção."
          : "Alfinete fixado novamente na obra."
      );
    } catch (err) {
      setErrorMessage(
        err instanceof Error
          ? err.message
          : "Não foi possível registrar seu alfinete agora."
      );
    } finally {
      submittingRef.current = false;
      setBusy(false);
    }
  };

  const handleRemovePin = async () => {
    if (submittingRef.current) return;
    setErrorMessage(null);
    setSuccessMessage(null);

    submittingRef.current = true;
    setBusy(true);
    try {
      const res = await fetch(
        `/api/artworks/${encodeURIComponent(artworkId)}/pins/me`,
        {
          method: "DELETE",
          cache: "no-store",
        }
      );

      const data = (await res.json().catch(() => null)) as {
        ok?: boolean;
        message?: string;
        state?: ArtworkPinsStateDTO;
      } | null;

      if (!res.ok || !data?.ok || !data.state) {
        throw new Error(
          data?.message ?? "Não foi possível retirar seu alfinete agora."
        );
      }

      onStateUpdated(data.state);
      setSuccessMessage(
        "Seu alfinete foi retirado. A obra continua salva na sua Coleção."
      );
    } catch (err) {
      setErrorMessage(
        err instanceof Error
          ? err.message
          : "Não foi possível retirar seu alfinete agora."
      );
    } finally {
      submittingRef.current = false;
      setBusy(false);
    }
  };

  return (
    <section
      aria-label="Alfinetes e Hype da obra"
      className="rounded-xl border border-white/[0.08] bg-[#111113] p-5 space-y-4"
    >
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="space-y-0.5">
          <p className="font-mono text-[10px] tracking-[0.16em] text-[#8E8E93] uppercase">
            Hype · Alfinetes
          </p>
          <p
            data-testid="artwork-hype-count"
            className="font-mono text-sm text-[#F5F5F7] tabular-nums"
          >
            {state.hype} {state.hype === 1 ? "alfinete ativo" : "alfinetes ativos"}
          </p>
        </div>

        {state.viewer_has_unlocked && state.pins.length > 0 ? (
          <button
            type="button"
            onClick={onTogglePinsLayer}
            aria-pressed={showPinsLayer}
            className="inline-flex items-center gap-1.5 rounded-lg border border-white/15 bg-[#16161A] px-3 py-1.5 font-mono text-[10px] tracking-[0.12em] text-[#F5F5F7] uppercase transition-colors hover:border-white/40 cursor-pointer"
          >
            <Layers className="size-3.5" aria-hidden="true" />
            <span>{showPinsLayer ? "Ver obra limpa" : "Ver intervenções"}</span>
          </button>
        ) : null}
      </div>

      {!state.viewer_has_unlocked && state.hype > 0 ? (
        <p className="text-xs leading-relaxed text-[#8E8E93]">
          Alfinete esta obra com seu vulgo e PIN para ver as intervenções ativas
          e salvá-la na sua Coleção.
        </p>
      ) : null}

      {state.viewer_is_author ? (
        <p className="rounded-lg border border-white/10 bg-[#09090B] px-3.5 py-2.5 text-xs text-[#8E8E93]">
          Esta obra pertence ao seu vulgo ({state.viewer_vulgo}). Cada
          participante só pode alfinetar obras de outros artistas.
        </p>
      ) : state.viewer_has_active_pin ? (
        <div className="flex flex-wrap items-center gap-2.5">
          <button
            type="button"
            disabled={busy}
            onClick={handleRemovePin}
            className="inline-flex items-center gap-2 rounded-lg border border-white/20 bg-[#16161A] px-4 py-2 font-mono text-[11px] text-[#F5F5F7] uppercase transition-colors hover:border-[#ff4d2e] hover:text-[#ff4d2e] disabled:opacity-50 cursor-pointer"
          >
            <PinOff className="size-3.5" aria-hidden="true" />
            <span>{busy ? "Retirando..." : "Retirar meu alfinete"}</span>
          </button>

          <Link
            href="/colecao"
            className="font-mono text-[11px] text-[#8E8E93] underline underline-offset-4 hover:text-[#F5F5F7]"
          >
            Abrir minha Coleção →
          </Link>
        </div>
      ) : !isComposing ? (
        <div className="flex flex-wrap items-center gap-3">
          <button
            type="button"
            disabled={busy}
            onClick={() => {
              setErrorMessage(null);
              setSuccessMessage(null);
              onOpenComposer();
            }}
            className="inline-flex items-center gap-2 rounded-lg bg-[#ff4d2e] px-4 py-2.5 font-mono text-[11px] font-medium tracking-[0.12em] text-white uppercase transition-opacity hover:opacity-90 disabled:opacity-50 cursor-pointer"
          >
            <Pin className="size-3.5" aria-hidden="true" />
            <span>
              {state.viewer_has_unlocked ? "Alfinetar novamente" : "Alfinetar obra"}
            </span>
          </button>

          {state.viewer_authenticated ? (
            <span className="font-mono text-[11px] text-[#8E8E93]">
              como <strong className="text-[#F5F5F7]">{state.viewer_vulgo}</strong>
            </span>
          ) : null}
        </div>
      ) : (
        <form
          onSubmit={handleSubmitPin}
          className="space-y-4 rounded-xl border border-white/15 bg-[#09090B] p-4"
        >
          <p className="text-xs leading-relaxed text-[#8E8E93]">
            Toque ou clique sobre a imagem da obra para posicionar o alfinete. A
            imagem original permanece intacta.
          </p>

          <div className="space-y-2">
            <span className="block font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
              Estilo da intervenção
            </span>
            <div className="grid grid-cols-2 gap-2 sm:grid-cols-4">
              {PIN_STYLES.map((opt) => (
                <button
                  key={opt.value}
                  type="button"
                  onClick={() =>
                    onChangeDraft({ ...draftPlacement, style: opt.value })
                  }
                  className={`rounded-lg border px-2.5 py-1.5 font-mono text-[11px] uppercase transition-colors cursor-pointer ${
                    draftPlacement.style === opt.value
                      ? "border-[#ff4d2e] bg-[#ff4d2e]/15 text-[#F5F5F7]"
                      : "border-white/10 bg-[#111113] text-[#8E8E93] hover:border-white/30"
                  }`}
                >
                  {opt.label}
                </button>
              ))}
            </div>
          </div>

          <div className="grid gap-3 sm:grid-cols-2">
            <label className="space-y-1 text-xs">
              <span className="block font-mono text-[10px] text-[#8E8E93] uppercase">
                Escala ({draftPlacement.scale.toFixed(1)}×)
              </span>
              <input
                type="range"
                min={0.5}
                max={2.5}
                step={0.1}
                value={draftPlacement.scale}
                onChange={(e) =>
                  onChangeDraft({
                    ...draftPlacement,
                    scale: Number(e.target.value),
                  })
                }
                className="w-full accent-[#ff4d2e]"
              />
            </label>

            <label className="space-y-1 text-xs">
              <span className="block font-mono text-[10px] text-[#8E8E93] uppercase">
                Inclinação ({draftPlacement.rotation}°)
              </span>
              <input
                type="range"
                min={-35}
                max={35}
                step={1}
                value={draftPlacement.rotation}
                onChange={(e) =>
                  onChangeDraft({
                    ...draftPlacement,
                    rotation: Number(e.target.value),
                  })
                }
                className="w-full accent-[#ff4d2e]"
              />
            </label>
          </div>

          <label className="block space-y-1 text-xs">
            <span className="block font-mono text-[10px] text-[#8E8E93] uppercase">
              Nota curta no alfinete (opcional, máx. 40 caracteres)
            </span>
            <input
              type="text"
              maxLength={40}
              value={draftPlacement.note ?? ""}
              onChange={(e) =>
                onChangeDraft({
                  ...draftPlacement,
                  note: e.target.value || null,
                })
              }
              placeholder="Ex.: visto na rua, peso!"
              className="w-full rounded-lg border border-white/15 bg-[#111113] px-3 py-2 text-xs text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
            />
          </label>

          {!state.viewer_authenticated ? (
            <div className="grid gap-3 border-t border-white/[0.08] pt-3 sm:grid-cols-2">
              <label className="block space-y-1 text-xs">
                <span className="block font-medium text-[#F5F5F7]">
                  Seu vulgo *
                </span>
                <input
                  type="text"
                  required
                  minLength={2}
                  maxLength={40}
                  value={vulgo}
                  onChange={(e) => setVulgo(e.target.value)}
                  placeholder="Seu vulgo cadastrado"
                  className="w-full rounded-lg border border-white/15 bg-[#111113] px-3 py-2 text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
                />
              </label>

              <label className="block space-y-1 text-xs">
                <span className="block font-medium text-[#F5F5F7]">
                  Seu PIN *
                </span>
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
                    className="w-full rounded-lg border border-white/15 bg-[#111113] py-2 pr-9 pl-3 font-mono text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
                  />
                  <button
                    type="button"
                    aria-label={showPin ? "Ocultar PIN" : "Mostrar PIN"}
                    onClick={() => setShowPin((v) => !v)}
                    className="absolute top-1/2 right-2.5 -translate-y-1/2 text-[#8E8E93] hover:text-[#F5F5F7] cursor-pointer"
                  >
                    {showPin ? (
                      <EyeOff className="size-3.5" aria-hidden="true" />
                    ) : (
                      <Eye className="size-3.5" aria-hidden="true" />
                    )}
                  </button>
                </div>
              </label>
            </div>
          ) : null}

          <div className="flex flex-wrap items-center gap-2.5 pt-1">
            <button
              type="submit"
              disabled={busy}
              className="inline-flex items-center gap-2 rounded-lg bg-[#ff4d2e] px-4 py-2 font-mono text-[11px] font-medium text-white uppercase transition-opacity hover:opacity-90 disabled:opacity-50 cursor-pointer"
            >
              <Pin className="size-3.5" aria-hidden="true" />
              <span>{busy ? "Fixando..." : "Confirmar alfinete"}</span>
            </button>

            <button
              type="button"
              disabled={busy}
              onClick={onCloseComposer}
              className="rounded-lg border border-white/15 bg-[#16161A] px-3.5 py-2 font-mono text-[11px] text-[#8E8E93] uppercase hover:text-[#F5F5F7] cursor-pointer"
            >
              Cancelar
            </button>
          </div>
        </form>
      )}

      {errorMessage ? (
        <p
          role="alert"
          className="rounded-lg border border-[#ff4d2e]/40 bg-[#ff4d2e]/10 px-3 py-2 text-xs text-[#F5F5F7]"
        >
          {errorMessage}
        </p>
      ) : null}

      {successMessage ? (
        <div
          role="status"
          className="flex flex-wrap items-center justify-between gap-2 rounded-lg border border-[#4ADE80]/30 bg-[#4ADE80]/10 px-3 py-2 text-xs text-[#F5F5F7]"
        >
          <span>{successMessage}</span>
          <Link
            href="/colecao"
            className="font-mono text-[11px] text-[#4ADE80] underline underline-offset-4"
          >
            Ver Coleção →
          </Link>
        </div>
      ) : null}

      {state.viewer_has_unlocked && state.pins.length > 0 ? (
        <div className="space-y-2 border-t border-white/[0.06] pt-3">
          <p className="font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
            Intervenções ativas nesta obra
          </p>
          <ul className="flex flex-wrap gap-2">
            {state.pins.map((item) => (
              <li key={item.id}>
                <Link
                  href={`/vulgo/${item.participant_vulgo_slug}`}
                  className="inline-flex items-center gap-1.5 rounded-full border border-white/10 bg-[#09090B] px-2.5 py-1 font-mono text-[11px] text-[#F5F5F7]/85 hover:border-white/30"
                >
                  <span
                    aria-hidden="true"
                    className="size-2 rounded-full"
                    style={{ backgroundColor: item.participant_accent_color }}
                  />
                  <span>{item.participant_vulgo}</span>
                  {item.is_mine ? (
                    <span className="text-[10px] text-[#D0BD65]">(seu)</span>
                  ) : null}
                </Link>
              </li>
            ))}
          </ul>
        </div>
      ) : null}
    </section>
  );
}
