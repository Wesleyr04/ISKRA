import * as React from "react";
import { cn } from "@/lib/utils";

export interface EditorialProseProps
  extends React.HTMLAttributes<HTMLDivElement> {
  children: React.ReactNode;
}

export function EditorialProse({
  children,
  className,
  ...props
}: EditorialProseProps) {
  return (
    <div
      className={cn(
        "type-editorial-body max-w-[var(--iskra-reading-measure)] space-y-5 text-charcoal/92",
        className
      )}
      {...props}
    >
      {children}
    </div>
  );
}
