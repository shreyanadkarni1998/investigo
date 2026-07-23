import Link from "next/link";
import clsx from "clsx";

interface FlowHeaderProps {
  progressPct: number;
  onClose?: () => void;
  closeHref?: string;
  className?: string;
}

export function FlowHeader({ progressPct, onClose, closeHref, className }: FlowHeaderProps) {
  const closeButtonClasses =
    "flex h-9 w-9 flex-none items-center justify-center rounded-xl border-none bg-bg text-[18px] font-bold text-muted";

  return (
    <div className={clsx("flex items-center gap-3.5", className)}>
      {closeHref ? (
        <Link href={closeHref} className={closeButtonClasses}>
          ×
        </Link>
      ) : (
        <button type="button" onClick={onClose} className={closeButtonClasses}>
          ×
        </button>
      )}
      <div className="h-2.5 flex-1 overflow-hidden rounded-full bg-border">
        <div
          className="h-full rounded-full bg-gradient-to-r from-green to-blue transition-[width] duration-500 ease-out"
          style={{ width: `${progressPct}%` }}
        />
      </div>
    </div>
  );
}
