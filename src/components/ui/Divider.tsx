import * as React from "react";
import { cn } from "@/lib/utils";

export interface DividerProps extends React.HTMLAttributes<HTMLDivElement> {
  label?: string;
  tone?: "light" | "dark";
}

export function Divider({
  label,
  tone = "dark",
  className,
  ...props
}: DividerProps) {
  const lineClass = "bg-white/[0.08]";

  if (!label) {
    return (
      <div
        role="separator"
        data-tone={tone}
        className={cn("h-px w-full", lineClass, className)}
        {...props}
      />
    );
  }

  return (
    <div
      role="separator"
      aria-label={label}
      data-tone={tone}
      className={cn("flex items-center gap-4", className)}
      {...props}
    >
      <span className="font-mono text-[11px] font-medium tracking-[0.16em] text-[#8E8E93] uppercase shrink-0">
        {label}
      </span>
      <span aria-hidden="true" className={cn("h-px flex-1", lineClass)} />
    </div>
  );
}
