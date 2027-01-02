import * as React from "react";
import type { Metadata } from "next";
import Link from "next/link";
import { ArrowRight, FolderOpen, Map } from "lucide-react";
import { ArcoRuidoCRT } from "@/components/ui/ArcoRuidoCRT";

export const metadata: Metadata = {
  title: "Sinal",
  description:
    "Salve. Você sintonizou a Ruído — obras na rua, mapa de território e acervo aberto de arquivos livres.",
};

/**
 * Rota pública de boas-vindas `/sinal` para QR Codes institucionais na rua:
 * - Acesso 100% aberto (sem login, sem cadastro de vulgo e sem pedido de GPS);
 * - Foco total na chegada (sem barra inferior poluindo a primeira dobra mobile 360px–390px);
 * - Topo com ArcoRuidoCRT compacto + texto curto de alto contraste + 2 botões + link discreto para /dominio.
 */
export default function SinalPage() {
  return (
    <main
      id="main-content"
      data-testid="sinal-welcome-page"
      className="relative flex min-h-dvh w-full flex-col items-center justify-center overflow-x-clip bg-[#0c0c0c] px-5 py-6 text-[#f4f1ea] selection:bg-[#6FA3B8] selection:text-[#0c0c0c] sm:px-8 sm:py-10"
    >
      {/* Textura sutil de granulação + halo ardósia discreto no fundo */}
      <div
        aria-hidden="true"
        className="pointer-events-none fixed inset-0 opacity-30"
        style={{
          backgroundImage:
            "radial-gradient(circle at 50% 18%, rgba(111,163,184,0.16) 0%, rgba(12,12,12,0) 56%), repeating-linear-gradient(to bottom, rgba(255,255,255,0.015) 0px, rgba(255,255,255,0.015) 1px, transparent 1px, transparent 3px)",
        }}
      />

      <section className="relative z-10 mx-auto flex w-full max-w-md flex-col items-center text-center space-y-5 sm:space-y-6">
        {/* 1. Topo: Arco CRT compacto sintonizando RUÍDO */}
        <ArcoRuidoCRT
          compact
          label="RUÍDO"
          ariaLabel="Portal analógico RUÍDO — toque para re-sintonizar o sinal"
          className="h-[192px] w-[128px] shrink-0 sm:h-[228px] sm:w-[152px]"
        />

        {/* 2. Bloco de texto curto e de alto contraste para leitura sob o sol */}
        <div className="space-y-3">
          <p className="font-mono text-[10px] tracking-[0.22em] text-[#6FA3B8] uppercase">
            FREQUÊNCIA ABERTA · RUÍDO
          </p>

          <h1
            className="text-[28px] leading-[1.1] font-normal tracking-[-0.02em] text-[#f4f1ea] sm:text-[34px]"
            style={{
              fontFamily:
                'var(--font-newsreader), var(--font-instrument-serif), Georgia, "Times New Roman", serif',
            }}
          >
            Salve. Você sintonizou a Ruído.
          </h1>

          <div className="space-y-2.5 text-[13.5px] leading-relaxed text-[#f4f1ea]/88 sm:text-sm">
            <p>
              A gente conecta a parede da rua ao digital — sem cadastro, sem
              algoritmo e sem pressa. Por aqui circulam obras espalhadas pela
              cidade, mapas de território e um acervo aberto de arquivos livres
              pra baixar.
            </p>
            <p className="text-[#f4f1ea]/75">
              Se quiser deixar sua marca, escolha um vulgo e entre no mapa. Se
              só quiser observar ou levar algo do acervo, a casa é sua.
            </p>
          </div>
        </div>

        {/* 3. Ações limpas logo abaixo (2 botões + link discreto para o Domínio) */}
        <div className="flex w-full flex-col gap-2.5 pt-1">
          <Link
            href="/obras"
            className="inline-flex w-full items-center justify-center gap-2 rounded-lg bg-[#6FA3B8] px-5 py-3 font-mono text-xs font-medium tracking-[0.12em] text-[#0c0c0c] uppercase transition-colors hover:bg-[#94C5D8]"
          >
            <span>Explorar obras</span>
            <ArrowRight className="size-3.5 shrink-0" aria-hidden="true" />
          </Link>

          <Link
            href="/acervo"
            className="inline-flex w-full items-center justify-center gap-2 rounded-lg border border-white/20 bg-transparent px-5 py-3 font-mono text-xs tracking-[0.12em] text-[#f4f1ea] uppercase transition-colors hover:border-[#6FA3B8] hover:text-[#94C5D8]"
          >
            <FolderOpen className="size-3.5 shrink-0" aria-hidden="true" />
            <span>Abrir acervo livre</span>
          </Link>

          <Link
            href="/dominio"
            className="mt-1 inline-flex items-center justify-center gap-1.5 py-1.5 font-mono text-[11px] tracking-[0.1em] text-[#8E8E93] underline underline-offset-4 transition-colors hover:text-[#f4f1ea]"
          >
            <Map className="size-3.5 shrink-0" aria-hidden="true" />
            <span>Ver o mapa (Domínio)</span>
          </Link>
        </div>
      </section>
    </main>
  );
}
