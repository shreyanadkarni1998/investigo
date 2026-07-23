import Link from "next/link";
import { Button } from "@/components/ui/Button";

export function ComingSoon({ title }: { title: string }) {
  return (
    <div className="flex min-h-[400px] w-full max-w-[480px] flex-col items-center justify-center rounded-[28px] bg-white px-9 py-16 text-center shadow-elevated">
      <div className="mb-5 flex h-20 w-20 items-center justify-center rounded-full bg-tint-blue text-[36px]">🚧</div>
      <h1 className="mb-2.5 text-[22px] font-extrabold text-navy">{title}</h1>
      <p className="mb-8 max-w-[320px] text-[15px] leading-[1.6] text-muted">
        This lesson&apos;s content is still being written — check back soon.
      </p>
      <Link href="/learn" className="w-full">
        <Button variant="navy">Back to Path</Button>
      </Link>
    </div>
  );
}
