import Link from "next/link";
import { Logo } from "@/components/marketing/Logo";
import { ConceptVisual } from "@/components/shared/ConceptVisual";

export const metadata = { title: "About: InvestiGo" };

export default function AboutPage() {
  return (
    <div className="min-h-screen w-full bg-soft">
      {/* Nav */}
      <div className="border-b border-border bg-white">
        <div className="mx-auto flex max-w-[1100px] items-center justify-between gap-5 px-6 py-[18px] sm:px-8">
          <Link href="/" className="flex flex-1 items-center gap-2.5">
            <Logo size={30} radius={9} />
            <span className="text-[17px] font-extrabold text-navy">InvestiGo</span>
          </Link>
          <Link href="/" className="text-[14px] font-semibold text-muted hover:text-navy">
            ← Back to home
          </Link>
        </div>
      </div>

      {/* Hero */}
      <div className="mx-auto max-w-[760px] px-6 pb-5 pt-20 text-center sm:px-8">
        <div className="mb-[22px] inline-flex items-center gap-2 rounded-full bg-tint-green px-3.5 py-[7px] text-[13px] font-bold text-[#166534]">
          <span>🌱</span>
          <span>About InvestiGo</span>
        </div>
        <h1 className="mb-5 text-[32px] font-extrabold leading-[1.15] tracking-[-0.01em] text-navy sm:text-[42px]">
          Learn before you invest.
        </h1>
      </div>

      {/* Body */}
      <div className="mx-auto max-w-[720px] px-6 pb-[100px] sm:px-8">
        <div className="flex flex-col gap-[26px] text-[17px] leading-[1.75] text-[#374151]">
          <p>
            <strong className="text-navy">InvestiGo</strong> is a modern investment learning platform designed for
            people who want to start investing but don&apos;t know where to begin. We understand that the biggest
            barrier isn&apos;t a lack of interest, it&apos;s the fear of losing money, making the wrong decisions,
            or feeling overwhelmed by financial jargon.
          </p>

          <p className="m-0 rounded-2xl bg-tint-blue px-6 py-5 text-[20px] font-bold text-navy">
            That&apos;s why InvestiGo lets you learn before you invest.
          </p>

          <p>
            Our platform combines bite-sized lessons, real-world examples, and AI-powered quizzes to help you build
            confidence one step at a time. There is{" "}
            <strong className="text-navy">no account and no sign-up</strong>. Just pick a level, open a chapter,
            and start learning immediately.
          </p>

          <p>
            At InvestiGo, mistakes are part of the learning process. If you answer a quiz question incorrectly,
            our AI explains why and helps you understand the concept before moving on. By learning through
            practice instead of expensive mistakes, you&apos;ll develop the knowledge and confidence needed to
            make informed financial decisions.
          </p>

          <p>
            Whether you&apos;re a student, a young professional, or someone who has always wanted to invest but
            never knew where to start, InvestiGo provides a safe, engaging, and gamified environment to master the
            fundamentals of investing.
          </p>
        </div>

        <div className="mt-10 grid grid-cols-2 gap-4 sm:grid-cols-4">
          <AboutPillar icon="lightbulb" tone="gold" label="Learn" />
          <AboutPillar icon="target" tone="blue" label="Quiz Yourself" />
          <AboutPillar icon="growth" tone="green" label="Build Confidence" />
          <AboutPillar icon="shield" tone="purple" label="Zero Risk" />
        </div>

        <div className="mt-10 rounded-[24px] bg-navy px-9 py-10">
          <div className="mb-3.5 text-[13px] font-bold uppercase tracking-[.04em] text-[#94A3B8]">Our Mission</div>
          <p className="m-0 text-[22px] font-bold leading-[1.5] text-white">
            Empower every beginner to become a confident investor through education, practice, and technology, so
            that when it&apos;s time to invest real money, you&apos;re investing with knowledge, not fear.
          </p>
        </div>

        <div className="mt-12 flex justify-center">
          <Link
            href="/learn"
            className="rounded-2xl bg-green px-8 py-[18px] text-[17px] font-bold text-white shadow-[0_10px_24px_rgba(34,197,94,0.28)] hover:bg-green-dark"
          >
            Start Learning Free
          </Link>
        </div>
      </div>
    </div>
  );
}

function AboutPillar({
  icon,
  tone,
  label,
}: {
  icon: Parameters<typeof ConceptVisual>[0]["icon"];
  tone: Parameters<typeof ConceptVisual>[0]["tone"];
  label: string;
}) {
  return (
    <div className="flex flex-col items-center gap-2.5 rounded-2xl border border-border bg-white px-4 py-6 text-center">
      <ConceptVisual icon={icon} tone={tone} size="sm" />
      <div className="text-[12.5px] font-bold text-navy">{label}</div>
    </div>
  );
}
