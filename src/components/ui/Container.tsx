import * as React from "react";
import { cn } from "@/lib/utils";

export type ContainerWidth = "narrow" | "reading" | "default" | "wide";

const WIDTH_CLASSES: Record<ContainerWidth, string> = {
  narrow: "max-w-2xl",
  reading: "max-w-3xl",
  default: "max-w-[1280px]",
  wide: "max-w-[1440px]",
};

export interface ContainerProps extends React.HTMLAttributes<HTMLDivElement> {
  width?: ContainerWidth;
  as?: "div" | "section" | "article" | "header" | "footer";
}

export function Container({
  width = "default",
  as: Component = "div",
  className,
  ...props
}: ContainerProps) {
  return (
    <Component
      className={cn(
        "mx-auto w-full px-5 sm:px-8 lg:px-12",
        WIDTH_CLASSES[width],
        className
      )}
      {...props}
    />
  );
}
