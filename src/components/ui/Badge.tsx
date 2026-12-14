import * as React from "react";
import { cva, type VariantProps } from "class-variance-authority";
import { cn } from "@/lib/utils";

const badgeVariants = cva(
  "inline-flex items-center gap-1.5 font-tech text-[11px] font-medium tracking-[0.14em] uppercase leading-none transition-colors",
  {
    variants: {
      variant: {
        default: "border border-stone/70 bg-surface/65 px-2.5 py-1 text-charcoal",
        subtle: "bg-transparent px-0 py-0.5 text-muted-foreground",
        oxide: "border border-oxide/35 bg-oxide/10 px-2.5 py-1 text-oxide",
        spark: "border border-spark/60 bg-spark/20 px-2.5 py-1 text-charcoal",
        dark: "border border-paper/25 bg-charcoal px-2.5 py-1 text-paper",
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
