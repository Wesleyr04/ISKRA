import * as React from "react";
import { cn } from "@/lib/utils";

export interface InputProps
  extends React.InputHTMLAttributes<HTMLInputElement> {
  label?: string;
  hint?: string;
  error?: string;
  tone?: "light" | "dark";
}

export const Input = React.forwardRef<HTMLInputElement, InputProps>(
  function Input(
    { id, label, hint, error, tone = "dark", className, ...props },
    ref
  ) {
    const generatedId = React.useId();
    const inputId = id ?? generatedId;
    const hintId = hint ? `${inputId}-hint` : undefined;
    const errorId = error ? `${inputId}-error` : undefined;

    const describedBy = [errorId, hintId].filter(Boolean).join(" ") || undefined;

    return (
      <div className="flex w-full flex-col gap-1.5">
        {label ? (
          <label
            htmlFor={inputId}
            className="font-mono text-[11px] font-medium tracking-[0.14em] text-[#8E8E93] uppercase"
          >
            {label}
          </label>
        ) : null}

        <input
          ref={ref}
          id={inputId}
          aria-invalid={error ? true : undefined}
          aria-describedby={describedBy}
          data-tone={tone}
          className={cn(
            "h-11 w-full rounded-xl border border-white/[0.12] bg-[#111113] px-3.5 font-sans text-sm text-[#F5F5F7] placeholder:text-[#8E8E93]/70 transition-colors focus:border-white focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white",
            error && "border-red-400/70 focus:border-red-400",
            className
          )}
          {...props}
        />

        {error ? (
          <p id={errorId} role="alert" className="font-sans text-xs text-red-400">
            {error}
          </p>
        ) : null}

        {hint && !error ? (
          <p id={hintId} className="font-sans text-xs text-[#8E8E93]">
            {hint}
          </p>
        ) : null}
      </div>
    );
  }
);
