import { ButtonHTMLAttributes, forwardRef } from "react";
import clsx from "clsx";

type Variant = "navy" | "green" | "outline" | "danger" | "ghost";

const VARIANT_CLASSES: Record<Variant, string> = {
  navy: "bg-navy text-white hover:bg-navy-light disabled:bg-border disabled:text-muted2",
  green:
    "bg-green text-white shadow-[0_10px_24px_rgba(34,197,94,0.28)] hover:bg-green-dark disabled:bg-border disabled:text-muted2 disabled:shadow-none",
  outline:
    "bg-white text-navy border border-border hover:bg-bg disabled:text-muted2",
  danger: "bg-error text-white hover:brightness-95 disabled:bg-border disabled:text-muted2",
  ghost: "bg-transparent text-error hover:opacity-80",
};

interface ButtonProps extends ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: Variant;
  fullWidth?: boolean;
}

export const Button = forwardRef<HTMLButtonElement, ButtonProps>(function Button(
  { variant = "navy", fullWidth = true, className, children, disabled, ...props },
  ref,
) {
  return (
    <button
      ref={ref}
      disabled={disabled}
      className={clsx(
        "inline-flex items-center justify-center gap-2 rounded-2xl px-7 py-4 text-[16px] font-bold transition-colors cursor-pointer disabled:cursor-not-allowed",
        fullWidth && "w-full",
        VARIANT_CLASSES[variant],
        className,
      )}
      {...props}
    >
      {children}
    </button>
  );
});
