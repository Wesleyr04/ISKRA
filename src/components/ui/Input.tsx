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
    { id, label, hint, error, tone = "light", className, ...props },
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
            className={cn(
              "font-tech text-[11px] font-medium tracking-[0.14em] uppercase",
              tone === "dark" ? "text-paper/80" : "text-muted-foreground"
            )}
          >
            {label}
          </label>
        ) : null}

        <input
          ref={ref}
          id={inputId}
          aria-invalid={error ? true : undefined}
          aria-describedby={describedBy}
          className={cn(
            "h-11 w-full rounded-none border px-3.5 font-sans text-sm transition-colors focus-visible:outline-2 focus-visible:outline-offset-2",
            tone === "dark"
              ? "border-paper/30 bg-charcoal text-paper placeholder:text-paper/45 focus:border-paper focus-visible:outline-spark"
              : "border-stone bg-paper text-charcoal placeholder:text-muted-foreground/70 focus:border-charcoal focus-visible:outline-charcoal",
            error && "border-oxide focus:border-oxide",
            className
          )}
          {...props}
        />

        {error ? (
          <p
            id={errorId}
            role="alert"
            className={cn(
              "font-sans text-xs",
              tone === "dark" ? "text-spark" : "text-oxide"
            )}
          >
            {error}
          </p>
        ) : null}

        {hint && !error ? (
          <p
            id={hintId}
            className={cn(
              "font-sans text-xs",
              tone === "dark" ? "text-paper/65" : "text-muted-foreground"
            )}
          >
            {hint}
          </p>
        ) : null}
      </div>
    );
  }
);
