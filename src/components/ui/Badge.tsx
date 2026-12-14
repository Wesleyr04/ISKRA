import * as React from "react";
import { cva, type VariantProps } from "class-variance-authority";
import { cn } from "@/lib/utils";

const badgeVariants = cva(
  "inline-flex items-center gap-1.5 font-tech text-[11px] font-medium tracking-[0.14em] uppercase leading-none transition-colors",
  {
    variants: {
      variant: {
        default: "border border-stone bg-surface px-2.5 py-1 text-charcoal",
        subtle: "bg-transparent px-0 py-0.5 text-muted-foreground",
        oxide: "border border-oxide bg-oxide px-2.5 py-1 text-paper",
        spark: "border border-charcoal/25 bg-spark px-2.5 py-1 text-charcoal",
        dark: "border border-charcoal bg-charcoal px-2.5 py-1 text-paper",
      },
    },
    defaultVariants: {
      variant: "default",
    },
  }
);

export interface BadgeProps
  extends React.HTMLAttributes<HTMLSpanElement>,
    VariantProps<typeof badgeVariants> {}

export function Badge({ className, variant, ...props }: BadgeProps) {
  return (
    <span className={cn(badgeVariants({ variant }), className)} {...props} />
  );
}
