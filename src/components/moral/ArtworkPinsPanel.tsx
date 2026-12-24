"use client";

import * as React from "react";
import Link from "next/link";
import { Eye, EyeOff, Layers, Pin, PinOff } from "lucide-react";
import type { ArtworkPinsStateDTO } from "@/domain/types/moral";
import type { PinPointCoords } from "./ArtworkPinOverlay";

export interface ArtworkPinsPanelProps {
  readonly artworkId: string;
  readonly state: ArtworkPinsStateDTO;
  readonly showPinsLayer: boolean;
  readonly onTogglePinsLayer: () => void;
  readonly isComposing: boolean;
  readonly draftCoords: PinPointCoords;
  readonly onOpenComposer: () => void;
  readonly onCloseComposer: () => void;
  readonly onStateUpdated: (nextState: ArtworkPinsStateDTO) => void;
}

/**
 * Barra compacta de Alfinete + Hype acoplada diretamente abaixo da imagem da obra.
 * - Zero controles de estilo/escala/rotação/nota (o gesto é apenas cravar o alfinete);
 * - Mantém obra e confirmação visíveis juntos na viewport mobile;
 * - Reutiliza sessão HttpOnly do participante ("Alfinetando como @vulgo · Trocar")
 *   para evitar redigitar vulgo e PIN a cada alfinete.
 */
export function ArtworkPinsPanel({
  artworkId,
  state,
  showPinsLayer,
  onTogglePinsLayer,
  isComposing,
  draftCoords,
  onOpenComposer,
  onCloseComposer,
  onStateUpdated,
}: ArtworkPinsPanelProps) {
  const [vulgo, setVulgo] = React.useState("");
  const [pin, setPin] = React.useState("");
  const [showPin, setShowPin] = React.useState(false);
  const [switchingAccount, setSwitchingAccount] = React.useState(false);
  const [busy, setBusy] = React.useState(false);
  const [errorMessage, setErrorMessage] = React.useState<string | null>(null);
  const [successMessage, setSuccessMessage] = React.useState<string | null>(null);
  const submittingRef = React.useRef(false);

  const needsCredentials = !state.viewer_authenticated || switchingAccount;

  const handleSwitchParticipant = async () => {
    setErrorMessage(null);
    setSuccessMessage(null);
    setSwitchingAccount(true);
    try {
      await fetch("/api/participants/session", {
        method: "DELETE",
        cache: "no-store",
      });
      onStateUpdated({
        ...state,
        viewer_authenticated: false,
        viewer_vulgo: null,
        viewer_is_author: false,
        viewer_has_unlocked: false,
        viewer_has_active_pin: false,
        viewer_active_pin_id: null,
        pins: [],
      });
    } catch {
      // Mesmo se falhar rede, abre os campos para trocar vulgo+PIN
    }
  };

  const handleSubmitPin = async (e: React.FormEvent) => {
    e.preventDefault();
    if (submittingRef.current) return;
    setErrorMessage(null);
    setSuccessMessage(null);

    if (needsCredentials) {
      if (vulgo.trim().length < 2 || pin.trim().length < 4) {
        setErrorMessage("Informe seu vulgo e seu PIN para alfinetar esta obra.");
        return;
      }
    }

    submittingRef.current = true;
    setBusy(true);
    try {
      const payload: Record<string, unknown> = {
        placement: {
          x: draftCoords.x,
          y: draftCoords.y,
        },
      };
      if (needsCredentials) {
        payload.vulgo = vulgo.trim();
        payload.pin = pin;
      }

      const res = await fetch(
        `/api/artworks/${encodeURIComponent(artworkId)}/pins`,
        {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          cache: "no-store",
          body: JSON.stringify(payload),
        }
      );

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
      setSwitchingAccount(false);
      setPin("");
      setSuccessMessage(
        data.pin?.is_first_pin
          ? "Alfinete cravado! Obra salva na sua Coleção."
          : "Alfinete cravado novamente."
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
        "Alfinete retirado. A obra continua salva na sua Coleção."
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
      className="rounded-xl border border-white/[0.08] bg-[#111113] px-4 py-3.5 space-y-3"
    >
      {/* Linha principal compacta acoplada à imagem */}
      <div className="flex flex-wrap items-center justify-between gap-2.5">
        <div className="flex items-center gap-2.5">
          <p
            data-testid="artwork-hype-count"
            className="font-mono text-xs text-[#F5F5F7] tabular-nums"
          >
            {state.hype} {state.hype === 1 ? "alfinete ativo" : "alfinetes ativos"}
          </p>

          {state.viewer_has_unlocked && state.pins.length > 0 ? (
            <button
              type="button"
              onClick={onTogglePinsLayer}
              aria-pressed={showPinsLayer}
              className="inline-flex items-center gap-1 rounded-md border border-white/15 bg-[#16161A] px-2.5 py-1 font-mono text-[10px] tracking-[0.1em] text-[#F5F5F7] uppercase transition-colors hover:border-white/40 cursor-pointer"
            >
              <Layers className="size-3" aria-hidden="true" />
              <span>{showPinsLayer ? "Obra limpa" : "Ver alfinetes"}</span>
            </button>
          ) : null}
        </div>

        {!isComposing ? (
          state.viewer_is_author ? (
            <div className="flex items-center gap-2 text-[11px] text-[#8E8E93]">
              <span>Sua obra ({state.viewer_vulgo})</span>
              <button
                type="button"
                onClick={handleSwitchParticipant}
                className="font-mono text-[10px] text-[#F5F5F7]/80 underline underline-offset-4 hover:text-[#ff4d2e] cursor-pointer"
              >
                Trocar
              </button>
            </div>
          ) : state.viewer_has_active_pin ? (
            <div className="flex flex-wrap items-center gap-2.5">
              <button
                type="button"
                disabled={busy}
                onClick={handleRemovePin}
                className="inline-flex items-center gap-1.5 rounded-lg border border-white/20 bg-[#16161A] px-3 py-1.5 font-mono text-[11px] text-[#F5F5F7] uppercase transition-colors hover:border-[#ff4d2e] hover:text-[#ff4d2e] disabled:opacity-50 cursor-pointer"
              >
                <PinOff className="size-3.5" aria-hidden="true" />
                <span>{busy ? "Retirando..." : "Retirar meu alfinete"}</span>
              </button>

              <Link
                href="/colecao"
                className="font-mono text-[11px] text-[#8E8E93] underline underline-offset-4 hover:text-[#F5F5F7]"
              >
                Coleção →
              </Link>
            </div>
          ) : (
            <button
              type="button"
              disabled={busy}
              onClick={() => {
                setErrorMessage(null);
                setSuccessMessage(null);
                onOpenComposer();
              }}
              className="inline-flex items-center gap-1.5 rounded-lg bg-[#ff4d2e] px-3.5 py-2 font-mono text-[11px] font-medium tracking-[0.1em] text-white uppercase transition-opacity hover:opacity-90 disabled:opacity-50 cursor-pointer"
            >
              <Pin className="size-3.5" aria-hidden="true" />
              <span>
                {state.viewer_has_unlocked
                  ? "Alfinetar novamente"
                  : "Alfinetar obra"}
              </span>
            </button>
          )
        ) : null}
      </div>

      {/* Formulário mínimo de confirmação acoplado logo abaixo da imagem */}
      {isComposing ? (
        <form
          onSubmit={handleSubmitPin}
          className="space-y-3 border-t border-white/[0.08] pt-3"
        >
          <p className="font-mono text-[11px] text-[#D0BD65]">
            Toque na imagem para cravar o alfinete
          </p>

          {!needsCredentials && state.viewer_vulgo ? (
            <div className="flex flex-wrap items-center justify-between gap-2 rounded-lg border border-white/10 bg-[#09090B] px-3 py-2 text-xs text-[#8E8E93]">
              <span>
                Alfinetando como{" "}
                <strong className="font-mono text-[#F5F5F7]">
                  @{state.viewer_vulgo}
                </strong>
              </span>
              <button
                type="button"
                onClick={handleSwitchParticipant}
                className="font-mono text-[11px] text-[#F5F5F7] underline underline-offset-4 hover:text-[#ff4d2e] cursor-pointer"
              >
                Trocar
              </button>
            </div>
          ) : (
            <div className="space-y-2">
              <div className="grid grid-cols-2 gap-2.5">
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
                    placeholder="Vulgo"
                    className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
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
                      placeholder="PIN"
                      className="w-full rounded-lg border border-white/15 bg-[#09090B] py-2 pr-8 pl-3 font-mono text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
                    />
                    <button
                      type="button"
                      aria-label={showPin ? "Ocultar PIN" : "Mostrar PIN"}
                      onClick={() => setShowPin((v) => !v)}
                      className="absolute top-1/2 right-2 -translate-y-1/2 text-[#8E8E93] hover:text-[#F5F5F7] cursor-pointer"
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

              <p className="text-[11px] leading-snug text-[#8E8E93]">
                Ainda não tem vulgo? Ele é criado ao{" "}
                <Link
                  href="/enviar"
                  className="font-mono text-[#F5F5F7] underline underline-offset-4 hover:text-[#ff4d2e]"
                >
                  publicar uma obra
                </Link>
                .
              </p>
            </div>
          )}

          <div className="flex items-center gap-2">
            <button
              type="submit"
              disabled={busy}
              className="inline-flex flex-1 items-center justify-center gap-1.5 rounded-lg bg-[#ff4d2e] px-4 py-2.5 font-mono text-[11px] font-medium text-white uppercase transition-opacity hover:opacity-90 disabled:opacity-50 cursor-pointer sm:flex-none"
            >
              <Pin className="size-3.5" aria-hidden="true" />
              <span>{busy ? "Cravando..." : "Confirmar alfinete"}</span>
            </button>

            <button
              type="button"
              disabled={busy}
              onClick={() => {
                setSwitchingAccount(false);
                setErrorMessage(null);
                onCloseComposer();
              }}
              className="rounded-lg border border-white/15 bg-[#16161A] px-3.5 py-2.5 font-mono text-[11px] text-[#8E8E93] uppercase hover:text-[#F5F5F7] cursor-pointer"
            >
              Cancelar
            </button>
          </div>
        </form>
      ) : null}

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
    </section>
  );
}
