import clsx from "clsx";
import { InvestingIcon, type IconName } from "@/components/icons/InvestingIcons";
import type { IconTone } from "@/lib/data/lessonIcons";

const GRADIENTS: Record<IconTone, string> = {
  blue: "bg-gradient-to-br from-[#60A5FA] to-[#1D4ED8]",
  green: "bg-gradient-to-br from-[#4ADE80] to-[#15803D]",
  gold: "bg-gradient-to-br from-[#FBBF24] to-[#B45309]",
  purple: "bg-gradient-to-br from-[#A78BFA] to-[#6D28D9]",
  red: "bg-gradient-to-br from-[#F87171] to-[#B91C1C]",
};

export function LessonBanner({
  icon,
  tone,
  height = 150,
}: {
  icon: IconName;
  tone: IconTone;
  height?: number;
}) {
  return (
    <div
      className={clsx("relative flex w-full flex-none items-center justify-center overflow-hidden", GRADIENTS[tone])}
      style={{ height }}
    >
      <div className="absolute -left-8 -top-10 h-32 w-32 rounded-full bg-white/10" />
      <div className="absolute -right-10 -bottom-12 h-40 w-40 rounded-full bg-white/10" />
      <div className="absolute right-12 top-5 h-8 w-8 rounded-full bg-white/15" />
      <div className="absolute bottom-6 left-14 h-5 w-5 rounded-full bg-white/15" />
      <InvestingIcon name={icon} className="relative h-16 w-16 text-white drop-shadow-[0_4px_10px_rgba(0,0,0,0.2)]" />
    </div>
  );
}
