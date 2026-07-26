import Image from "next/image";

export function Logo({ size = 34 }: { size?: number; radius?: number }) {
  return (
    <Image
      src="/logo.png"
      alt="InvestiGo logo"
      width={size}
      height={size}
      className="flex-none object-contain"
      priority
    />
  );
}
