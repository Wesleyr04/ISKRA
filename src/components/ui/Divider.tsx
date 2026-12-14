import * as React from "react";
import { cn } from "@/lib/utils";

export interface DividerProps extends React.HTMLAttributes<HTMLDivElement> {
  label?: string;
  tone?: "light" | "dark";
}

export function Divider({
  label,
  tone = "light",
  className,
  ...props
}: DividerProps) {
  const lineClass =
    tone === "dark" ? "bg-paper/20" : "bg-stone/65";

  if (!label) {
    return (
      <div
        role="separator"
        className={cn("h-px w-full", lineClass, className)}
        {...props}
      />
    );
  }

  return (
    <div
      role="separator"
      aria-label={label}
      className={cn("flex items-center gap-4", className)}
      {...props}
    >
      <span
        className={cn(
          "font-tech text-[11px] font-medium tracking-[0.16em] uppercase shrink-0",
          tone === "dark" ? "text-paper/75" : "text-muted-foreground"
        )}
      >
        {label}
      </span>
      <span aria-hidden="true" className={cn("h-px flex-1", lineClass)} />
    </div>
  );
}
