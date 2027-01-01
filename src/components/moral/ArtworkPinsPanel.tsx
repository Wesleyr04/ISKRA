"use client";

import * as React from "react";
import Link from "next/link";
import {
  Bookmark,
  BookmarkCheck,
  Eye,
  EyeOff,
  HelpCircle,
  MapPin,
  Pin,
  PinOff,
  RefreshCw,
  ShieldCheck,
} from "lucide-react";
import type { ArtworkPinsStateDTO } from "@/domain/types/moral";
import { DEFAULT_VULGO_COLOR } from "@/lib/circulation/vulgo-palette";
import {
  DEFAULT_URBAN_GEO_MAX_AGE_MS,
  DEFAULT_URBAN_GEO_TIMEOUT_MS,
  inspectGeolocationPermissionState,
  requestDeviceGeolocation,
  type GeolocationPermissionStatus,
} from "@/lib/geo/client-geolocation";
import { VulgoColorPicker } from "@/components/circulation/VulgoColorPicker";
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
  readonly onStateUpdated: (
    nextState: ArtworkPinsStateDTO,
    options?: { revealPins?: boolean }
  ) => void;
}

const MAX_SALVE_LENGTH = 140;

/**
 * Barra de ações da obra:
 * - Botão principal "Alfinetar" (abre o acordeão de posicionamento + "Um salve" somente sob demanda);
 * - Botão discreto "Salvar na coleção" / "Na coleção" (100% independente de Moral);
 * - Controle discreto `📍 N alfinetes · Ver salves` / `Ocultar alfinetes` (obra limpa por padrão);
 * - Captura de GPS robusta que diferencia permissão bloqueada de erro de sinal e oferece "Tentar novamente".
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
  const [salve, setSalve] = React.useState("");
  const [accentColor, setAccentColor] =
    React.useState<string>(DEFAULT_VULGO_COLOR);
  const [showPin, setShowPin] = React.useState(false);
  const [switchingAccount, setSwitchingAccount] = React.useState(false);
  const [busy, setBusy] = React.useState(false);
  const [collectionBusy, setCollectionBusy] = React.useState(false);
  const [collectionAuthOpen, setCollectionAuthOpen] = React.useState(false);
  const [showInterferenceHint, setShowInterferenceHint] = React.useState(false);
  const [errorMessage, setErrorMessage] = React.useState<string | null>(null);
  const [geoRetryAvailable, setGeoRetryAvailable] = React.useState(false);
  const [geoPermissionHint, setGeoPermissionHint] =
    React.useState<GeolocationPermissionStatus | null>(null);
  const [successMessage, setSuccessMessage] = React.useState<string | null>(
    null
  );
  const submittingRef = React.useRef(false);

  // Diagnóstico passivo quando o painel de alfinete é aberto (jamais dispara GPS automaticamente)
  React.useEffect(() => {
    if (!isComposing) return;
    let active = true;
    void inspectGeolocationPermissionState().then((perm) => {
      if (active) setGeoPermissionHint(perm);
    });
    return () => {
      active = false;
    };
  }, [isComposing]);

  const needsCredentials = !state.viewer_authenticated || switchingAccount;
  const inCollection = Boolean(state.viewer_in_collection);

  const handleSwitchParticipant = async () => {
    setErrorMessage(null);
    setGeoRetryAvailable(false);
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
        viewer_has_active_pin: false,
        viewer_active_pin_id: null,
        viewer_in_collection: false,
        pins: state.pins.map((p) => ({ ...p, is_mine: false })),
      });
    } catch {
      // Mesmo se falhar rede, abre campos de credenciais
    }
  };

  const executePinSubmit = async () => {
    if (submittingRef.current) return;
    setErrorMessage(null);
    setGeoRetryAvailable(false);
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
      const geoOutcome = await requestDeviceGeolocation({
        timeoutMs: DEFAULT_URBAN_GEO_TIMEOUT_MS,
        maximumAgeMs: DEFAULT_URBAN_GEO_MAX_AGE_MS,
      });
      if (!geoOutcome.ok) {
        if (geoOutcome.permissionState) {
          setGeoPermissionHint(geoOutcome.permissionState);
        }
        setErrorMessage(geoOutcome.message);
        setGeoRetryAvailable(geoOutcome.canRetry);
        return;
      }
      setGeoPermissionHint("granted");

      const trimmedSalve = salve.trim();
      const payload: Record<string, unknown> = {
        placement: {
          x: draftCoords.x,
          y: draftCoords.y,
          note: trimmedSalve.length > 0 ? trimmedSalve : null,
        },
        salve: trimmedSalve.length > 0 ? trimmedSalve : null,
        location: {
          latitude: geoOutcome.latitude,
          longitude: geoOutcome.longitude,
          accuracy_meters: geoOutcome.accuracy_meters,
        },
      };
      if (needsCredentials) {
        payload.vulgo = vulgo.trim();
        payload.pin = pin;
        payload.accent_color = accentColor;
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
        state?: ArtworkPinsStateDTO;
      } | null;

      if (!res.ok || !data?.ok || !data.state) {
        throw new Error(
          data?.message ?? "Não foi possível registrar seu alfinete agora."
        );
      }

      onStateUpdated(data.state, { revealPins: true });
      onCloseComposer();
      setSwitchingAccount(false);
      setPin("");
      setSalve("");
      setSuccessMessage("Alfinete cravado!");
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

  const handleSubmitPin = (e: React.FormEvent) => {
    e.preventDefault();
    void executePinSubmit();
  };

  const handleRemovePin = async () => {
    if (submittingRef.current) return;
    setErrorMessage(null);
    setGeoRetryAvailable(false);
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
      setSuccessMessage("Seu alfinete foi retirado.");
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

  const handleToggleCollection = async (withCredentials = false) => {
    if (collectionBusy) return;
    setErrorMessage(null);
    setGeoRetryAvailable(false);
    setSuccessMessage(null);

    if (!state.viewer_authenticated && !withCredentials) {
      setCollectionAuthOpen((prev) => !prev);
      return;
    }

    if (withCredentials) {
      if (vulgo.trim().length < 2 || pin.trim().length < 4) {
        setErrorMessage(
          "Informe seu vulgo e seu PIN para salvar esta obra na Coleção."
        );
        return;
      }
    }

    setCollectionBusy(true);
    try {
      if (inCollection && !withCredentials) {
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
            data?.message ?? "Não foi possível remover da Coleção agora."
          );
        }
        onStateUpdated({ ...state, viewer_in_collection: false });
        setSuccessMessage("Obra removida da sua Coleção.");
      } else {
        const body: Record<string, unknown> = { artwork_id: artworkId };
        if (withCredentials) {
          body.vulgo = vulgo.trim();
          body.pin = pin;
          body.accent_color = accentColor;
        }
        const res = await fetch("/api/collection", {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          cache: "no-store",
          body: JSON.stringify(body),
        });
        const data = (await res.json().catch(() => null)) as {
          ok?: boolean;
          message?: string;
          viewer_vulgo?: string;
        } | null;
        if (!res.ok || !data?.ok) {
          throw new Error(
            data?.message ?? "Não foi possível salvar na Coleção agora."
          );
        }
        onStateUpdated({
          ...state,
          viewer_authenticated: true,
          viewer_vulgo: data.viewer_vulgo ?? state.viewer_vulgo,
          viewer_in_collection: true,
        });
        setCollectionAuthOpen(false);
        setPin("");
        setSuccessMessage("Obra salva na sua Coleção.");
      }
    } catch (err) {
      setErrorMessage(
        err instanceof Error
          ? err.message
          : "Não foi possível atualizar sua Coleção agora."
      );
    } finally {
      setCollectionBusy(false);
    }
  };

  return (
    <section
      aria-label="Alfinetes, salves e coleção da obra"
      className="rounded-xl border border-white/[0.08] bg-[#111113] px-4 py-3.5 space-y-3"
    >
      {/* Barra principal de ações em 2 linhas equilibradas (mobile-first) */}
      <div className="space-y-2.5">
        {/* Linha 1: ALFINETAR (destaque) + Salvar na coleção (discreto) dividindo a largura sem truncar em 360-390px */}
        <div
          data-testid="artwork-primary-actions-row"
          className={
            !isComposing
              ? "grid grid-cols-[minmax(0,1fr)_minmax(0,1.18fr)] gap-2 sm:grid-cols-2"
              : "flex items-center gap-2"
          }
        >
          {!isComposing ? (
            state.viewer_is_author ? (
              <div className="flex items-center justify-center gap-2 rounded-lg border border-white/10 bg-[#09090B] px-3 py-2 text-[11px] text-[#8E8E93]">
                <span className="truncate">Sua obra ({state.viewer_vulgo})</span>
                <button
                  type="button"
                  onClick={handleSwitchParticipant}
                  className="shrink-0 font-mono text-[10px] text-[#F5F5F7]/80 underline underline-offset-4 hover:text-[#94C5D8] cursor-pointer"
                >
                  Trocar
                </button>
              </div>
            ) : state.viewer_has_active_pin ? (
              <button
                type="button"
                disabled={busy}
                onClick={handleRemovePin}
                className="inline-flex w-full items-center justify-center gap-1.5 rounded-lg border border-white/20 bg-[#16161A] px-3 py-2 font-mono text-[11px] text-[#F5F5F7] uppercase transition-colors hover:border-[#6FA3B8] hover:text-[#94C5D8] disabled:opacity-50 cursor-pointer"
              >
                <PinOff className="size-3.5 shrink-0" aria-hidden="true" />
                <span className="truncate">
                  {busy ? "Retirando..." : "Retirar meu alfinete"}
                </span>
              </button>
            ) : (
              <button
                type="button"
                disabled={busy}
                onClick={() => {
                  setErrorMessage(null);
                  setGeoRetryAvailable(false);
                  setSuccessMessage(null);
                  setCollectionAuthOpen(false);
                  onOpenComposer();
                }}
                className="inline-flex w-full items-center justify-center gap-1.5 rounded-lg bg-[#6FA3B8] px-3 py-2 font-mono text-[11px] font-medium tracking-[0.1em] text-[#0c0c0c] uppercase transition-colors hover:bg-[#94C5D8] disabled:opacity-50 cursor-pointer"
              >
                <Pin className="size-3.5 shrink-0" aria-hidden="true" />
                <span>Alfinetar</span>
              </button>
            )
          ) : null}

          {/* Botão discreto de Coleção independente (zero impacto na Moral) */}
          <button
            type="button"
            data-testid="toggle-collection-button"
            disabled={collectionBusy}
            onClick={() => void handleToggleCollection(false)}
            aria-pressed={inCollection}
            className={`inline-flex w-full items-center justify-center gap-1.5 rounded-lg border px-2 py-2 font-mono text-[10.5px] whitespace-nowrap transition-colors cursor-pointer disabled:opacity-50 sm:px-3 sm:text-[11px] ${
              inCollection
                ? "border-[#f4f1ea]/40 bg-white/10 text-[#f4f1ea]"
                : "border-white/10 bg-transparent text-[#8E8E93] hover:border-white/30 hover:text-[#f4f1ea]"
            }`}
          >
            {inCollection ? (
              <BookmarkCheck className="size-3.5 shrink-0" aria-hidden="true" />
            ) : (
              <Bookmark className="size-3.5 shrink-0" aria-hidden="true" />
            )}
            <span>
              {collectionBusy
                ? "Salvando..."
                : inCollection
                  ? "Na coleção"
                  : "Salvar na coleção"}
            </span>
          </button>
        </div>

        {/* Linha 2: Controle de interferências em largura total (w-full centralizado) */}
        {state.hype > 0 ? (
          <div className="space-y-1.5">
            <button
              type="button"
              data-testid="toggle-salves-button"
              title="Marcas deixadas por quem passou por aqui."
              onClick={onTogglePinsLayer}
              aria-pressed={showPinsLayer}
              className="inline-flex w-full items-center justify-center gap-1.5 rounded-lg border border-white/15 bg-[#16161A] px-3 py-2 font-mono text-[11px] text-[#F5F5F7] transition-colors hover:border-white/40 cursor-pointer tabular-nums"
            >
              <MapPin
                className="size-3.5 shrink-0 text-[var(--pin-color,#DC2626)]"
                aria-hidden="true"
              />
              {showPinsLayer ? (
                <span>Ocultar interferências ({state.hype})</span>
              ) : (
                <span>
                  {state.hype}{" "}
                  {state.hype === 1 ? "interferência" : "interferências"} · Ver
                  salves
                </span>
              )}
            </button>
            <p className="text-center text-[11px] text-[#8E8E93]">
              Marcas deixadas por quem passou por aqui.
            </p>
          </div>
        ) : (
          <div className="flex items-center justify-center gap-1.5 rounded-lg border border-white/[0.06] bg-[#09090B]/60 px-3 py-1.5">
            <p
              data-testid="artwork-hype-count"
              className="inline-flex items-center gap-1.5 font-mono text-[11px] text-[#8E8E93] tabular-nums"
            >
              <MapPin
                className="size-3.5 shrink-0 text-[#8E8E93]"
                aria-hidden="true"
              />
              <span>0 interferências</span>
            </p>
            <button
              type="button"
              aria-label="O que são interferências?"
              aria-expanded={showInterferenceHint}
              title="Marcas deixadas por quem passou por aqui."
              onClick={() => setShowInterferenceHint((prev) => !prev)}
              className="inline-flex items-center text-[#8E8E93]/80 transition-colors hover:text-[#F5F5F7] cursor-pointer"
            >
              <HelpCircle className="size-3.5" aria-hidden="true" />
            </button>
          </div>
        )}

        {showInterferenceHint && state.hype === 0 ? (
          <p className="text-center text-[11px] text-[#8E8E93]">
            Marcas deixadas por quem passou por aqui.
          </p>
        ) : null}

        {/* Micro-dica direta para visitantes novos (1 frase) */}
        <p
          data-testid="artwork-actions-hint"
          className="text-center text-[11px] leading-snug text-[#8E8E93]/90"
        >
          Alfinetar marca sua presença na obra. Salvar guarda na sua coleção.
        </p>
      </div>

      {/* Mini-form inline discreto quando visitante sem sessão clica em "Salvar na coleção" */}
      {collectionAuthOpen && !state.viewer_authenticated && !isComposing ? (
        <form
          onSubmit={(e) => {
            e.preventDefault();
            void handleToggleCollection(true);
          }}
          className="space-y-3 border-t border-white/[0.08] pt-3"
        >
          <p className="font-mono text-[11px] text-[#f4f1ea]">
            Informe seu vulgo e PIN para salvar na sua Coleção (se for novo,
            criamos na hora).
          </p>
          <div className="grid grid-cols-2 gap-2.5">
            <input
              type="text"
              required
              minLength={2}
              maxLength={40}
              value={vulgo}
              onChange={(e) => setVulgo(e.target.value)}
              placeholder="Seu vulgo"
              aria-label="Vulgo para salvar na coleção"
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
            />
            <input
              type={showPin ? "text" : "password"}
              required
              minLength={4}
              maxLength={12}
              autoComplete="off"
              value={pin}
              onChange={(e) => setPin(e.target.value)}
              placeholder="Seu PIN"
              aria-label="PIN para salvar na coleção"
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 font-mono text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
            />
          </div>
          <div className="flex items-center gap-2">
            <button
              type="submit"
              disabled={collectionBusy}
              className="rounded-lg bg-white px-3.5 py-2 font-mono text-[11px] font-medium text-[#09090B] uppercase hover:opacity-90 disabled:opacity-50 cursor-pointer"
            >
              {collectionBusy ? "Salvando..." : "Salvar na coleção"}
            </button>
            <button
              type="button"
              onClick={() => setCollectionAuthOpen(false)}
              className="rounded-lg border border-white/15 bg-[#16161A] px-3 py-2 font-mono text-[11px] text-[#8E8E93] uppercase hover:text-[#F5F5F7] cursor-pointer"
            >
              Cancelar
            </button>
          </div>
        </form>
      ) : null}

      {/* Acordeão de alfinete: recolhido por padrão, abre somente ao clicar em "Alfinetar" */}
      {isComposing ? (
        <form
          onSubmit={handleSubmitPin}
          data-testid="pin-composer-form"
          className="space-y-3 border-t border-white/[0.08] pt-3"
        >
          <p className="font-mono text-[11px] text-[#D0BD65]">
            Toque na imagem para posicionar o alfinete
          </p>

          <label className="block space-y-1 text-xs">
            <span className="flex items-center justify-between font-medium text-[#F5F5F7]">
              <span>Um salve (opcional)</span>
              <span className="font-mono text-[10px] text-[#8E8E93] tabular-nums">
                {salve.length}/{MAX_SALVE_LENGTH}
              </span>
            </span>
            <input
              type="text"
              maxLength={MAX_SALVE_LENGTH}
              value={salve}
              onChange={(e) => setSalve(e.target.value)}
              placeholder="Deixe um rastro ou um recado pro próximo que passar por aqui..."
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 text-xs text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
            />
          </label>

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
                className="font-mono text-[11px] text-[#F5F5F7] underline underline-offset-4 hover:text-[#94C5D8] cursor-pointer"
              >
                Trocar
              </button>
            </div>
          ) : (
            <div className="space-y-2.5">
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

              <VulgoColorPicker
                value={accentColor}
                onChange={setAccentColor}
                label="Cor do vulgo (para novos vulgos)"
                disabled={busy}
              />

              <p className="text-[11px] leading-snug text-[#8E8E93]">
                Se o vulgo ainda não existir, ele será criado automaticamente ao
                cravar o alfinete.
              </p>
            </div>
          )}

          <p className="inline-flex items-start gap-1.5 text-[11px] leading-snug text-[#8E8E93]">
            <ShieldCheck
              className="mt-0.5 size-3.5 shrink-0 text-[#4ADE80]"
              aria-hidden="true"
            />
            <span>
              Sua localização exata nunca é salva — apenas a região aproximada
              (~750 m).
            </span>
          </p>

          {geoPermissionHint === "denied" && !errorMessage ? (
            <div
              role="note"
              className="rounded-lg border border-amber-400/35 bg-amber-500/10 px-3 py-2 text-[11px] leading-relaxed text-[#F5F5F7]"
            >
              A localização está bloqueada neste navegador. Libere no ícone de
              cadeado ao lado do endereço antes de confirmar o alfinete.
            </div>
          ) : null}

          <div className="flex items-center gap-2">
            <button
              type="submit"
              disabled={busy}
              className="inline-flex flex-1 items-center justify-center gap-1.5 rounded-lg bg-[#6FA3B8] px-4 py-2.5 font-mono text-[11px] font-medium text-[#0c0c0c] uppercase transition-colors hover:bg-[#94C5D8] disabled:opacity-50 cursor-pointer sm:flex-none"
            >
              <Pin className="size-3.5 shrink-0" aria-hidden="true" />
              <span>{busy ? "Validando GPS..." : "Confirmar alfinete"}</span>
            </button>

            <button
              type="button"
              disabled={busy}
              onClick={() => {
                setSwitchingAccount(false);
                setErrorMessage(null);
                setGeoRetryAvailable(false);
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
        <div
          role="alert"
          className="rounded-lg border border-red-500/40 bg-red-500/10 px-3 py-2.5 space-y-2 text-xs text-[#F5F5F7]"
        >
          <p className="leading-relaxed">{errorMessage}</p>
          {geoRetryAvailable && isComposing ? (
            <button
              type="button"
              disabled={busy}
              onClick={() => void executePinSubmit()}
              className="inline-flex items-center gap-1.5 rounded-md border border-white/25 bg-[#09090B] px-2.5 py-1 font-mono text-[10px] text-[#F5F5F7] uppercase hover:border-white disabled:opacity-50 cursor-pointer"
            >
              <RefreshCw className="size-3 shrink-0" aria-hidden="true" />
              <span>Tentar novamente</span>
            </button>
          ) : null}
        </div>
      ) : null}

      {successMessage ? (
        <div
          role="status"
          className="flex flex-wrap items-center justify-between gap-2 rounded-lg border border-[#4ADE80]/30 bg-[#4ADE80]/10 px-3 py-2 text-xs text-[#F5F5F7]"
        >
          <span>{successMessage}</span>
          {inCollection ? (
            <Link
              href="/colecao"
              className="font-mono text-[11px] text-[#4ADE80] underline underline-offset-4"
            >
              Ver Coleção →
            </Link>
          ) : null}
        </div>
      ) : null}
    </section>
  );
}
