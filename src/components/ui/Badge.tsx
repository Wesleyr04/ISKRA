import * as React from "react";
import { cva, type VariantProps } from "class-variance-authority";
import { cn } from "@/lib/utils";

const badgeVariants = cva(
  "inline-flex items-center gap-1.5 rounded-full font-mono text-[10px] font-medium tracking-[0.14em] uppercase leading-none transition-colors",
  {
    variants: {
      variant: {
        default:
          "border border-white/[0.12] bg-[#111113] px-3 py-1 text-[#F5F5F7]",
        subtle: "bg-transparent px-0 py-0.5 text-[#8E8E93]",
        oxide:
          "border border-white/25 bg-white/10 px-3 py-1 text-white",
        spark:
          "border border-white bg-white px-3 py-1 text-[#09090B]",
        dark: "border border-white/[0.12] bg-black px-3 py-1 text-[#F5F5F7]",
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
