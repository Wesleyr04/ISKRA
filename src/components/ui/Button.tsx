import * as React from "react";
import { cva, type VariantProps } from "class-variance-authority";
import { cn } from "@/lib/utils";

export const buttonVariants = cva(
  "inline-flex items-center justify-center gap-2 rounded-xl font-sans text-sm font-medium transition-colors duration-200 cursor-pointer disabled:pointer-events-none disabled:opacity-40 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white",
  {
    variants: {
      variant: {
        primary: "border border-white bg-white text-[#09090B] hover:bg-white/90",
        secondary:
          "border border-white/20 bg-[#111113] text-[#F5F5F7] hover:border-white/50 hover:bg-[#18181C]",
        oxide:
          "border border-white/30 bg-white/10 text-white hover:bg-white hover:text-[#09090B]",
        ghost:
          "border border-transparent bg-transparent text-[#F5F5F7] hover:bg-white/[0.06]",
        link: "h-auto border-0 bg-transparent p-0 text-[#F5F5F7] underline decoration-white/30 underline-offset-4 hover:decoration-white",
      },
      size: {
        sm: "h-9 px-3.5 text-xs tracking-wide",
        md: "h-11 px-5 text-sm",
        lg: "h-12 px-7 text-sm",
        icon: "size-10 p-0",
      },
    },
    defaultVariants: {
      variant: "primary",
      size: "md",
    },
  }
);

export interface ButtonProps
  extends React.ButtonHTMLAttributes<HTMLButtonElement>,
    VariantProps<typeof buttonVariants> {}

export const Button = React.forwardRef<HTMLButtonElement, ButtonProps>(
  function Button({ className, variant, size, type = "button", ...props }, ref) {
    return (
      <button
        ref={ref}
        type={type}
        className={cn(buttonVariants({ variant, size }), className)}
        {...props}
      />
    );
  }
);
