"use client";

import * as React from "react";
import { ChevronDown, Search, X } from "lucide-react";
import { cn } from "@/lib/utils";

export interface CityComboboxOption {
  readonly value: string;
  readonly label: string;
  readonly badge?: string;
  readonly searchText?: string;
}

export interface CityComboboxProps {
  options: readonly CityComboboxOption[];
  value: string;
  onChange: (value: string) => void;
  ariaLabel: string;
  placeholder?: string;
  emptyOptionLabel?: string;
  disabled?: boolean;
  required?: boolean;
  className?: string;
  inputClassName?: string;
}

export function normalizeCitySearchText(raw: string): string {
  return raw
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .trim();
}

export function CityCombobox({
  options,
  value,
  onChange,
  ariaLabel,
  placeholder = "Buscar cidade...",
  emptyOptionLabel,
  disabled = false,
  required = false,
  className,
  inputClassName,
}: CityComboboxProps) {
  const listboxId = React.useId();
  const containerRef = React.useRef<HTMLDivElement | null>(null);
  const inputRef = React.useRef<HTMLInputElement | null>(null);

  const selectedOption = React.useMemo(
    () => options.find((opt) => opt.value === value) ?? null,
    [options, value]
  );

  const [open, setOpen] = React.useState(false);
  const [query, setQuery] = React.useState("");
  const [activeIndex, setActiveIndex] = React.useState(0);

  const displayLabel = selectedOption
    ? selectedOption.badge
      ? `${selectedOption.label} · ${selectedOption.badge}`
      : selectedOption.label
    : "";

  const normalizedQuery = normalizeCitySearchText(query);

  const filteredOptions = React.useMemo(() => {
    const matches = normalizedQuery
      ? options.filter((opt) => {
          const haystack = normalizeCitySearchText(
            `${opt.label} ${opt.badge ?? ""} ${opt.searchText ?? ""}`
          );
          return haystack.includes(normalizedQuery);
        })
      : [...options];

    if (emptyOptionLabel && !normalizedQuery) {
      return [
        { value: "", label: emptyOptionLabel } as CityComboboxOption,
        ...matches,
      ];
    }

    return matches;
  }, [emptyOptionLabel, normalizedQuery, options]);

  React.useEffect(() => {
    if (!open) return;
    const handleOutside = (event: MouseEvent) => {
      if (
        containerRef.current &&
        !containerRef.current.contains(event.target as Node)
      ) {
        setOpen(false);
        setQuery("");
      }
    };
    document.addEventListener("mousedown", handleOutside);
    return () => document.removeEventListener("mousedown", handleOutside);
  }, [open]);

  const handleSelectOption = (opt: CityComboboxOption) => {
    onChange(opt.value);
    setOpen(false);
    setQuery("");
  };

  const handleKeyDown = (event: React.KeyboardEvent<HTMLInputElement>) => {
    if (disabled) return;

    if (event.key === "ArrowDown") {
      event.preventDefault();
      if (!open) {
        setOpen(true);
        setActiveIndex(0);
      } else {
        setActiveIndex((prev) =>
          filteredOptions.length > 0 ? (prev + 1) % filteredOptions.length : 0
        );
      }
      return;
    }

    if (event.key === "ArrowUp") {
      event.preventDefault();
      if (!open) {
        setOpen(true);
        setActiveIndex(Math.max(0, filteredOptions.length - 1));
      } else {
        setActiveIndex((prev) =>
          filteredOptions.length > 0
            ? (prev - 1 + filteredOptions.length) % filteredOptions.length
            : 0
        );
      }
      return;
    }

    if (event.key === "Home" && open) {
      event.preventDefault();
      setActiveIndex(0);
      return;
    }

    if (event.key === "End" && open) {
      event.preventDefault();
      setActiveIndex(Math.max(0, filteredOptions.length - 1));
      return;
    }

    if (event.key === "Enter" && open) {
      event.preventDefault();
      const target = filteredOptions[activeIndex];
      if (target) {
        handleSelectOption(target);
      }
      return;
    }

    if (event.key === "Escape" && open) {
      event.preventDefault();
      setOpen(false);
      setQuery("");
    }
  };

  const activeOptionId =
    open && filteredOptions[activeIndex]
      ? `${listboxId}-opt-${activeIndex}`
      : undefined;

  return (
    <div ref={containerRef} className={cn("relative", className)}>
      <div className="relative flex items-center">
        <Search
          className="pointer-events-none absolute left-3 size-3.5 text-[#8E8E93]"
          aria-hidden="true"
        />
        <input
          ref={inputRef}
          type="text"
          role="combobox"
          aria-label={ariaLabel}
          aria-expanded={open}
          aria-controls={listboxId}
          aria-autocomplete="list"
          aria-activedescendant={activeOptionId}
          disabled={disabled}
          required={required && !value}
          value={open ? query : displayLabel}
          placeholder={disabled ? placeholder : selectedOption ? displayLabel : placeholder}
          onFocus={() => {
            if (disabled) return;
            setOpen(true);
            setQuery("");
            setActiveIndex(0);
          }}
          onChange={(e) => {
            if (disabled) return;
            setQuery(e.target.value);
            setOpen(true);
            setActiveIndex(0);
          }}
          onKeyDown={handleKeyDown}
          className={cn(
            // Fonte >= 16px (`text-base`) no mobile evita auto-zoom no Safari iOS
            "w-full rounded-lg border border-white/15 bg-[#09090B] py-2 pr-14 pl-8 text-base sm:text-sm text-[#F5F5F7] placeholder:text-[#8E8E93]/75 focus:border-white focus:outline-none",
            inputClassName,
            disabled &&
              "cursor-not-allowed border-white/10 text-[#8E8E93] opacity-70"
          )}
        />

        <div className="absolute right-2 flex items-center gap-1">
          {!disabled && (value || query) ? (
            <button
              type="button"
              aria-label={`Limpar ${ariaLabel}`}
              onClick={() => {
                onChange("");
                setQuery("");
                setOpen(false);
                inputRef.current?.focus();
              }}
              className="rounded p-1 text-[#8E8E93] hover:text-[#F5F5F7] cursor-pointer"
            >
              <X className="size-3.5" aria-hidden="true" />
            </button>
          ) : null}

          <button
            type="button"
            tabIndex={-1}
            disabled={disabled}
            aria-label={`Abrir lista de ${ariaLabel}`}
            onClick={() => {
              if (disabled) return;
              setOpen((prev) => !prev);
              setQuery("");
              setActiveIndex(0);
              inputRef.current?.focus();
            }}
            className="rounded p-1 text-[#8E8E93] hover:text-[#F5F5F7] disabled:cursor-not-allowed cursor-pointer"
          >
            <ChevronDown
              className={cn(
                "size-3.5 transition-transform",
                open && "rotate-180"
              )}
              aria-hidden="true"
            />
          </button>
        </div>
      </div>

      {open && !disabled ? (
        <ul
          id={listboxId}
          role="listbox"
          aria-label={ariaLabel}
          className="absolute z-50 mt-1.5 max-h-60 w-full overflow-y-auto overscroll-contain rounded-xl border border-white/20 bg-[#111113] py-1 shadow-2xl [scrollbar-color:rgba(255,255,255,0.3)_#111113] [scrollbar-width:thin]"
        >
          {filteredOptions.length === 0 ? (
            <li className="px-3.5 py-3 text-xs text-[#8E8E93]">
              Nenhuma cidade encontrada para &ldquo;{query}&rdquo;.
            </li>
          ) : (
            filteredOptions.map((opt, idx) => {
              const isSelected = opt.value === value;
              const isHighlighted = idx === activeIndex;
              return (
                <li
                  key={`${opt.value || "__empty__"}-${idx}`}
                  id={`${listboxId}-opt-${idx}`}
                  role="option"
                  aria-selected={isSelected}
                  onMouseEnter={() => setActiveIndex(idx)}
                  onMouseDown={(e) => {
                    // Evita blur do input antes de disparar seleção
                    e.preventDefault();
                    handleSelectOption(opt);
                  }}
                  className={cn(
                    "flex cursor-pointer items-center justify-between gap-2 px-3.5 py-2.5 text-sm transition-colors",
                    isHighlighted
                      ? "bg-white/12 text-white"
                      : "text-[#F5F5F7]/90 hover:bg-white/[0.07]",
                    isSelected && "font-medium text-[#D0BD65]"
                  )}
                >
                  <span className="truncate">{opt.label}</span>
                  {opt.badge ? (
                    <span className="shrink-0 font-mono text-[10px] tracking-[0.08em] text-[#8E8E93] uppercase">
                      {opt.badge}
                    </span>
                  ) : null}
                </li>
              );
            })
          )}
        </ul>
      ) : null}
    </div>
  );
}
