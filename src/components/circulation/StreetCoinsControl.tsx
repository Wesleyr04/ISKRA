"use client";

import * as React from "react";
import {
  STREET_COIN_VALUES,
  STREET_PASS_LOCKED_NOTICE,
  type StreetCoinValue,
  type StreetCoinWalletDTO,
  type ThrowStreetCoinResultDTO,
} from "@/domain/types/coins";
import { cn } from "@/lib/utils";

const FLICK_UP_THRESHOLD_PX = 28;
const COIN_FLIP_DURATION_MS = 350;

export interface StreetCoinsControlProps {
  artworkId?: string;
  artworkSlug: string;
  initialWallet: StreetCoinWalletDTO;
  onThrowSuccess?: (result: ThrowStreetCoinResultDTO) => void;
}

function getCoinVisualWeightClasses(
  value: StreetCoinValue,
  selected: boolean
): string {
  if (selected) {
    return "border-[#ff4d2e] bg-[#1e1513] text-white -translate-y-1.5 shadow-[0_10px_24px_rgba(255,77,46,0.2)]";
  }
  switch (value) {
    case 4:
      return "border-white/45 bg-[#1b1b1e] text-[#f4f1ea] font-semibold hover:border-white/75";
    case 3:
      return "border-white/32 bg-[#17171a] text-[#f4f1ea]/95 font-medium hover:border-white/60";
    case 2:
      return "border-white/22 bg-[#141416] text-[#f4f1ea]/85 font-normal hover:border-white/45";
    case 1:
      return "border-white/14 bg-[#111113] text-[#f4f1ea]/75 font-normal hover:border-white/35";
  }
}

function safeVibrate(durationMs: number) {
  if (
    typeof navigator !== "undefined" &&
    typeof navigator.vibrate === "function"
  ) {
    try {
      navigator.vibrate(durationMs);
    } catch {
      // Silencioso quando o dispositivo/navegador não suporta vibração
    }
  }
}

/**
 * Moedas de Rua (`4 · 3 · 2 · 1`) — Exclusivo via passe de rua do QR Code:
 * - Acabamento fosco/industrial com `tabular-nums`, peso visual decrescente (`4` -> `1`);
 * - Moedas já gastas no dia (BRT) aparecem como slot vazio com contorno pontilhado;
 * - Suporta toque para selecionar + peteleco para cima (flick up) OU botão `Jogar +N`;
 * - Animação seca de giro vertical (~350ms) + `navigator.vibrate(20)` + rollback real em falha.
 */
export function StreetCoinsControl({
  artworkId,
  artworkSlug,
  initialWallet,
  onThrowSuccess,
}: StreetCoinsControlProps) {
  const [availableCoins, setAvailableCoins] = React.useState<
    readonly StreetCoinValue[]
  >(initialWallet.availableCoins);
  const [thrownOnArtwork, setThrownOnArtwork] =
    React.useState<StreetCoinValue | null>(initialWallet.thrownOnArtwork);
  const [moral, setMoral] = React.useState<number>(initialWallet.moral);
  const [selectedCoin, setSelectedCoin] =
    React.useState<StreetCoinValue | null>(null);
  const [flippingCoin, setFlippingCoin] =
    React.useState<StreetCoinValue | null>(null);
  const [submitting, setSubmitting] = React.useState(false);
  const [errorText, setErrorText] = React.useState<string | null>(null);

  const flickStartRef = React.useRef<{
    coin: StreetCoinValue;
    y: number;
  } | null>(null);
  const flickTriggeredRef = React.useRef(false);
  const endpointKey = artworkId?.trim() || artworkSlug;
  const hasStreetPass = initialWallet.hasStreetPass;
  const isLocked = !hasStreetPass && thrownOnArtwork === null;
  const isFinished = thrownOnArtwork !== null;

  const availableSet = React.useMemo(
    () => new Set<StreetCoinValue>(availableCoins),
    [availableCoins]
  );

  const executeThrow = React.useCallback(
    async (coinValue: StreetCoinValue) => {
      if (submitting || isLocked || isFinished) return;
      if (!availableSet.has(coinValue)) return;

      const prevAvailable = availableCoins;
      const prevMoral = moral;

      setSubmitting(true);
      setErrorText(null);
      setFlippingCoin(coinValue);
      safeVibrate(20);

      // Atualização otimista imediata da Moral e da carteira do dia
      setMoral(prevMoral + coinValue);
      setAvailableCoins(prevAvailable.filter((c) => c !== coinValue));

      const animPromise = new Promise<void>((resolve) => {
        window.setTimeout(resolve, COIN_FLIP_DURATION_MS);
      });

      try {
        const res = await fetch(
          `/api/obras/${encodeURIComponent(endpointKey)}/coins`,
          {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            cache: "no-store",
            body: JSON.stringify({ coinValue }),
          }
        );

        const data = (await res.json().catch(() => null)) as
          | (ThrowStreetCoinResultDTO & { error?: string; message?: string })
          | { ok?: false; error?: string; message?: string }
          | null;

        await animPromise;

        if (!res.ok || !data || data.ok !== true) {
          // Rollback completo em caso de erro de validação, passe ou rede
          setMoral(prevMoral);
          setAvailableCoins(prevAvailable);
          setFlippingCoin(null);
          setErrorText(
            (data && "error" in data && typeof data.error === "string"
              ? data.error
              : data && "message" in data && typeof data.message === "string"
                ? data.message
                : null) ?? "Não foi possível registrar sua moeda agora."
          );
          return;
        }

        setMoral(data.moral);
        setAvailableCoins(data.remainingCoins);
        setThrownOnArtwork(data.coinValue);
        setSelectedCoin(null);
        setFlippingCoin(null);
        onThrowSuccess?.(data);
      } catch {
        await animPromise;
        setMoral(prevMoral);
        setAvailableCoins(prevAvailable);
        setFlippingCoin(null);
        setErrorText("Erro de conexão ao registrar sua moeda.");
      } finally {
        setSubmitting(false);
      }
    },
    [
      availableCoins,
      availableSet,
      endpointKey,
      isFinished,
      isLocked,
      moral,
      onThrowSuccess,
      submitting,
    ]
  );

  const handleCoinPointerDown = (
    coin: StreetCoinValue,
    e: React.PointerEvent<HTMLButtonElement>
  ) => {
    if (isLocked || isFinished || submitting || !availableSet.has(coin)) return;
    flickTriggeredRef.current = false;
    flickStartRef.current = { coin, y: e.clientY };
  };

  const handleCoinPointerMove = (
    coin: StreetCoinValue,
    e: React.PointerEvent<HTMLButtonElement>
  ) => {
    const start = flickStartRef.current;
    if (!start || start.coin !== coin || flickTriggeredRef.current) return;
    if (selectedCoin !== coin) return;

    const dy = e.clientY - start.y;
    if (dy <= -FLICK_UP_THRESHOLD_PX) {
      flickTriggeredRef.current = true;
      flickStartRef.current = null;
      void executeThrow(coin);
    }
  };

  const handleCoinPointerEnd = (
    coin: StreetCoinValue,
    e: React.PointerEvent<HTMLButtonElement>
  ) => {
    const start = flickStartRef.current;
    flickStartRef.current = null;
    if (!start || start.coin !== coin || flickTriggeredRef.current) return;

    const dy = e.clientY - start.y;
    if (selectedCoin === coin && dy <= -FLICK_UP_THRESHOLD_PX) {
      flickTriggeredRef.current = true;
      void executeThrow(coin);
    }
  };

  const handleCoinClick = (coin: StreetCoinValue) => {
    if (flickTriggeredRef.current) {
      flickTriggeredRef.current = false;
      return;
    }
    if (isLocked || isFinished || submitting || !availableSet.has(coin)) return;
    setErrorText(null);
    setSelectedCoin((prev) => (prev === coin ? null : coin));
  };

  return (
    <section
      aria-label="Moedas de rua e moral da obra"
      className="border border-white/10 bg-[#141414]/85 p-4 sm:p-5 space-y-4"
    >
      <style>{`
        @keyframes iskraCoinFlip {
          0% {
            transform: translateY(-6px) rotateX(0deg) scale(1);
          }
          50% {
            transform: translateY(-22px) rotateX(270deg) scale(1.06);
          }
          100% {
            transform: translateY(-4px) rotateX(540deg) scale(0.96);
          }
        }
        .iskra-coin-flipping {
          animation: iskraCoinFlip ${COIN_FLIP_DURATION_MS}ms cubic-bezier(0.22, 1, 0.36, 1) forwards;
          transform-style: preserve-3d;
        }
      `}</style>

      {/* Cabeçalho sóbrio com Moral total */}
      <div className="flex flex-wrap items-baseline justify-between gap-2">
        <div className="flex items-baseline gap-2">
          <span
            data-testid="artwork-moral-value"
            className="font-mono text-2xl font-medium tracking-tight text-[#f4f1ea] tabular-nums"
          >
            {moral}
          </span>
          <span className="font-mono text-[11px] tracking-[0.18em] text-[#f4f1ea]/50 uppercase">
            moral
          </span>
        </div>

        <span className="font-mono text-[10px] tracking-[0.16em] text-[#f4f1ea]/45 uppercase tabular-nums">
          {availableCoins.length}/4 moedas hoje
        </span>
      </div>

      {/* Pós-ato: estado calmo após o arremesso */}
      {isFinished ? (
        <div className="space-y-3">
          <p
            data-testid="street-coin-thrown-notice"
            className="font-mono text-xs tracking-[0.06em] text-[#f4f1ea]/85 tabular-nums"
          >
            Você jogou +{thrownOnArtwork} nesta obra
          </p>

          <div
            aria-label="Carteira do dia"
            className="grid grid-cols-4 gap-2.5"
          >
            {STREET_COIN_VALUES.map((coin) => {
              const stillAvailable = availableSet.has(coin);
              const wasThisCoin = thrownOnArtwork === coin;
              return (
                <div
                  key={coin}
                  data-coin-slot={coin}
                  data-coin-state={stillAvailable ? "available" : "spent"}
                  className={cn(
                    "flex h-12 items-center justify-center rounded-full border font-mono text-sm tabular-nums",
                    stillAvailable
                      ? "border-white/20 bg-[#111113] text-[#f4f1ea]/65"
                      : wasThisCoin
                        ? "border-dashed border-[#ff4d2e]/40 bg-transparent text-[#ff4d2e]/45"
                        : "border-dashed border-white/15 bg-transparent text-[#f4f1ea]/20"
                  )}
                >
                  {stillAvailable ? `+${coin}` : "·"}
                </div>
              );
            })}
          </div>
        </div>
      ) : (
        /* Barra horizontal com as 4 moedas (4 · 3 · 2 · 1) */
        <div className="space-y-3">
          <div
            role="group"
            aria-label="Moedas disponíveis hoje"
            className="grid grid-cols-4 gap-2.5 pt-1"
            style={{ perspective: "520px" }}
          >
            {STREET_COIN_VALUES.map((coin) => {
              const isAvailable = availableSet.has(coin);
              const isSelected = selectedCoin === coin;
              const isFlipping = flippingCoin === coin;

              if (!isAvailable && !isFlipping) {
                return (
                  <div
                    key={coin}
                    role="img"
                    aria-label={`Moeda +${coin} já usada hoje`}
                    data-coin-slot={coin}
                    data-coin-state="spent"
                    className="flex h-13 items-center justify-center rounded-full border border-dashed border-white/15 bg-transparent font-mono text-xs text-[#f4f1ea]/20 tabular-nums select-none"
                  >
                    ·
                  </div>
                );
              }

              return (
                <button
                  key={coin}
                  type="button"
                  disabled={isLocked || submitting}
                  aria-pressed={isSelected}
                  aria-label={
                    isLocked
                      ? `Moeda +${coin} bloqueada — ${STREET_PASS_LOCKED_NOTICE}`
                      : isSelected
                        ? `Moeda +${coin} selecionada — arraste para cima ou clique em Jogar +${coin}`
                        : `Selecionar moeda +${coin}`
                  }
                  data-coin-slot={coin}
                  data-coin-state={isLocked ? "locked" : isSelected ? "selected" : "available"}
                  onClick={() => handleCoinClick(coin)}
                  onPointerDown={(e) => handleCoinPointerDown(coin, e)}
                  onPointerMove={(e) => handleCoinPointerMove(coin, e)}
                  onPointerUp={(e) => handleCoinPointerEnd(coin, e)}
                  onPointerCancel={() => {
                    flickStartRef.current = null;
                  }}
                  className={cn(
                    "relative flex h-13 items-center justify-center rounded-full border font-mono text-base tracking-tight tabular-nums select-none [touch-action:none] transition-all duration-150 focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-[#ff4d2e]",
                    isLocked
                      ? "cursor-not-allowed border-white/10 bg-[#111113]/60 text-[#f4f1ea]/30"
                      : cn(
                          "cursor-pointer",
                          getCoinVisualWeightClasses(coin, isSelected)
                        ),
                    isFlipping ? "iskra-coin-flipping" : ""
                  )}
                >
                  <span>+{coin}</span>
                </button>
              );
            })}
          </div>

          {isLocked ? (
            <p
              data-testid="street-pass-locked-notice"
              className="font-mono text-[11px] tracking-[0.06em] text-[#f4f1ea]/50"
            >
              {STREET_PASS_LOCKED_NOTICE}
            </p>
          ) : selectedCoin !== null ? (
            <div className="flex flex-wrap items-center justify-between gap-3 pt-1">
              <p className="font-mono text-[11px] text-[#f4f1ea]/55">
                Arraste a moeda para cima ou confirme:
              </p>
              <button
                type="button"
                disabled={submitting}
                onClick={() => void executeThrow(selectedCoin)}
                className="inline-flex items-center justify-center rounded-sm bg-[#ff4d2e] px-4 py-2 font-mono text-xs font-medium tracking-[0.12em] text-white uppercase tabular-nums transition hover:bg-[#ff4d2e]/90 disabled:opacity-50 cursor-pointer"
              >
                {submitting ? "Jogando..." : `Jogar +${selectedCoin}`}
              </button>
            </div>
          ) : availableCoins.length === 0 ? (
            <p className="font-mono text-[11px] text-[#f4f1ea]/50">
              Suas 4 moedas de hoje foram usadas · renova à meia-noite (BRT).
            </p>
          ) : (
            <p className="font-mono text-[11px] text-[#f4f1ea]/50">
              Toque em uma moeda para preparar o arremesso.
            </p>
          )}
        </div>
      )}

      {errorText ? (
        <p role="alert" className="font-mono text-[11px] text-[#ff4d2e]">
          {errorText}
        </p>
      ) : null}
    </section>
  );
}
