import type { SVGProps } from "react";

// A small library of simple line-art illustrations used to give lesson
// concepts and marketing sections a visual anchor instead of pure text.
// All icons share a 0 0 64 64 viewBox and stroke-based style so they read
// consistently at any size — color comes from the wrapping element via
// `currentColor`.

export type IconName =
  | "growth"
  | "pie"
  | "scale"
  | "piggybank"
  | "coins"
  | "basket"
  | "building"
  | "shield"
  | "bullbear"
  | "magnifier"
  | "calendar"
  | "payout"
  | "document"
  | "lightbulb"
  | "contract"
  | "rebalance"
  | "newspaper"
  | "candlestick"
  | "target";

type IconProps = SVGProps<SVGSVGElement>;

const base = {
  viewBox: "0 0 64 64",
  fill: "none",
  stroke: "currentColor",
  strokeWidth: 2.5,
  strokeLinecap: "round" as const,
  strokeLinejoin: "round" as const,
};

function GrowthIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <path d="M10 46h44" />
      <rect x="14" y="34" width="8" height="12" rx="1.5" />
      <rect x="28" y="26" width="8" height="20" rx="1.5" />
      <rect x="42" y="16" width="8" height="30" rx="1.5" />
      <path d="M14 20l10-6 8 5 12-9" />
      <path d="M38 8h8v8" />
    </svg>
  );
}

function PieIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <path d="M32 10a22 22 0 1 0 22 22H32z" />
      <path d="M32 10v22h22" />
      <path d="M32 32L18 46" />
    </svg>
  );
}

function ScaleIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <path d="M32 10v38" />
      <path d="M20 50h24" />
      <path d="M12 18h40" />
      <path d="M12 18L6 32a6 6 0 0 0 12 0z" />
      <path d="M52 18l-6 14a6 6 0 0 0 12 0z" />
      <circle cx="32" cy="10" r="3" />
    </svg>
  );
}

function PiggyBankIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <path d="M14 34a16 12 0 1 1 32 2c0 4-2 6-2 9v3h-6v-4h-12v4h-6v-6c-4-1-6-4-6-8z" />
      <circle cx="42" cy="30" r="1.5" fill="currentColor" stroke="none" />
      <path d="M22 22c0-4 3-7 7-7" />
      <path d="M46 26l6-4v8z" />
      <path d="M30 12v6" />
    </svg>
  );
}

function CoinsIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <ellipse cx="26" cy="44" rx="16" ry="6" />
      <path d="M10 44v-8c0 3.3 7.2 6 16 6s16-2.7 16-6v8" />
      <ellipse cx="26" cy="30" rx="16" ry="6" />
      <path d="M10 30v-8c0 3.3 7.2 6 16 6s16-2.7 16-6v8" />
      <ellipse cx="26" cy="16" rx="16" ry="6" />
      <path d="M46 20l4 3-4 3" />
    </svg>
  );
}

function BasketIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <path d="M12 26h40l-4 22a4 4 0 0 1-4 3.4H20a4 4 0 0 1-4-3.4z" />
      <path d="M20 26l4-14" />
      <path d="M44 26l-4-14" />
      <path d="M24 34v10" />
      <path d="M32 34v10" />
      <path d="M40 34v10" />
    </svg>
  );
}

function BuildingIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <rect x="16" y="10" width="26" height="42" rx="1.5" />
      <path d="M42 24h8v28h-8" />
      <path d="M22 18h4M30 18h4M22 26h4M30 26h4M22 34h4M30 34h4M22 42h4M30 42h4" />
      <path d="M26 52v-8h6v8" />
    </svg>
  );
}

function ShieldIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <path d="M32 8l18 6v14c0 14-9 22-18 28-9-6-18-14-18-28V14z" />
      <path d="M23 32l6 6 12-12" />
    </svg>
  );
}

function BullBearIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <path d="M8 42l12-14 8 6 14-18" opacity="0.95" />
      <path d="M34 10h8v8" />
      <path d="M8 50l12-8 8 4 14-12" opacity="0.5" />
      <path d="M34 44v-10h10" opacity="0.5" />
    </svg>
  );
}

function MagnifierIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <circle cx="27" cy="27" r="15" />
      <path d="M38 38l14 14" />
      <path d="M20 30l5-6 5 4 7-9" />
    </svg>
  );
}

function CalendarIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <rect x="10" y="14" width="44" height="38" rx="3" />
      <path d="M10 24h44" />
      <path d="M20 8v10M44 8v10" />
      <circle cx="20" cy="34" r="2" fill="currentColor" stroke="none" />
      <circle cx="32" cy="34" r="2" fill="currentColor" stroke="none" />
      <circle cx="44" cy="34" r="2" fill="currentColor" stroke="none" />
      <circle cx="20" cy="43" r="2" fill="currentColor" stroke="none" />
      <circle cx="32" cy="43" r="2" fill="currentColor" stroke="none" />
    </svg>
  );
}

function PayoutIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <circle cx="32" cy="26" r="14" />
      <path d="M32 19v14M27 22.5c0-2 2-3.5 5-3.5s5 1.3 5 3.3c0 4.5-10 2-10 6.4 0 2 2 3.5 5 3.5s5-1.5 5-3.5" />
      <path d="M14 48c4-4 10-6 18-6s14 2 18 6" />
    </svg>
  );
}

function DocumentIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <path d="M16 8h22l10 10v38H16z" />
      <path d="M38 8v10h10" />
      <path d="M22 34h20M22 41h20M22 27h10" />
    </svg>
  );
}

function LightbulbIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <path d="M32 6a16 16 0 0 0-8 30c2 1.3 3 3 3 5v3h10v-3c0-2 1-3.7 3-5A16 16 0 0 0 32 6z" />
      <path d="M27 50h10" />
      <path d="M28 56h8" />
      <path d="M32 16v14M26 24l6 6 6-6" opacity="0.6" />
    </svg>
  );
}

function ContractIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <rect x="14" y="10" width="36" height="44" rx="3" />
      <path d="M22 22h20M22 30h20M22 38h12" />
      <path d="M40 44l4 4 8-8" />
    </svg>
  );
}

function RebalanceIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <path d="M46 20a16 16 0 1 0 4 10" />
      <path d="M46 10v10h-10" />
      <path d="M18 44a16 16 0 0 1-4-10" opacity="0.6" />
      <path d="M18 54v-10h10" opacity="0.6" />
    </svg>
  );
}

function NewspaperIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <path d="M10 16h36v34a4 4 0 0 1-4 4H14a4 4 0 0 1-4-4z" />
      <path d="M46 16h8v30a4 4 0 0 1-4 4h-4" />
      <path d="M16 24h14M16 30h14M16 36v8h14v-8z" />
      <path d="M36 36l4-4 4 3 6-7" opacity="0.7" />
    </svg>
  );
}

function CandlestickIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <path d="M16 12v8M16 40v8" />
      <rect x="11" y="20" width="10" height="20" />
      <path d="M32 8v6M32 44v10" />
      <rect x="27" y="14" width="10" height="30" />
      <path d="M48 18v6M48 36v8" />
      <rect x="43" y="24" width="10" height="12" />
    </svg>
  );
}

function TargetIcon(props: IconProps) {
  return (
    <svg {...base} {...props}>
      <circle cx="32" cy="32" r="22" />
      <circle cx="32" cy="32" r="13" />
      <circle cx="32" cy="32" r="4" fill="currentColor" stroke="none" />
    </svg>
  );
}

const ICONS: Record<IconName, (props: IconProps) => React.ReactElement> = {
  growth: GrowthIcon,
  pie: PieIcon,
  scale: ScaleIcon,
  piggybank: PiggyBankIcon,
  coins: CoinsIcon,
  basket: BasketIcon,
  building: BuildingIcon,
  shield: ShieldIcon,
  bullbear: BullBearIcon,
  magnifier: MagnifierIcon,
  calendar: CalendarIcon,
  payout: PayoutIcon,
  document: DocumentIcon,
  lightbulb: LightbulbIcon,
  contract: ContractIcon,
  rebalance: RebalanceIcon,
  newspaper: NewspaperIcon,
  candlestick: CandlestickIcon,
  target: TargetIcon,
};

export function InvestingIcon({ name, ...props }: { name: IconName } & IconProps) {
  const Icon = ICONS[name];
  return <Icon {...props} />;
}
