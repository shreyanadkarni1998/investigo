import clsx from "clsx";
import { InvestingIcon, type IconName } from "@/components/icons/InvestingIcons";
import type { IconTone } from "@/lib/data/lessonIcons";

const TONE_STYLES: Record<IconTone, string> = {
  blue: "bg-tint-blue text-blue",
  green: "bg-tint-green text-green-dark",
  gold: "bg-tint-gold2 text-[#92400E]",
  purple: "bg-tint-purple text-purple",
  red: "bg-tint-red text-error",
};

const SIZE_STYLES = {
  sm: { box: "h-12 w-12 rounded-xl", icon: "h-6 w-6" },
  md: { box: "h-20 w-20 rounded-2xl", icon: "h-10 w-10" },
  lg: { box: "h-28 w-28 rounded-[28px]", icon: "h-14 w-14" },
};

export function ConceptVisual({
  icon,
  tone,
  size = "md",
  className,
}: {
  icon: IconName;
  tone: IconTone;
  size?: keyof typeof SIZE_STYLES;
  className?: string;
}) {
  const s = SIZE_STYLES[size];
  return (
    <div className={clsx("flex flex-none items-center justify-center", s.box, TONE_STYLES[tone], className)}>
      <InvestingIcon name={icon} className={s.icon} />
    </div>
  );
}
