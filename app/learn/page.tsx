import Link from "next/link";
import clsx from "clsx";
import { PHASES, getPhase, getLessonsByPhase } from "@/lib/curriculum";
import { getLessonVisual } from "@/lib/data/lessonIcons";
import { Logo } from "@/components/marketing/Logo";
import { ConceptVisual } from "@/components/shared/ConceptVisual";
import type { PhaseId } from "@/lib/types/curriculum";

export const metadata = { title: "Start Learning — InvestiGo" };

const LEVEL_EMOJI: Record<PhaseId, string> = {
  beginner: "🌱",
  intermediate: "📈",
  advanced: "🚀",
  certification: "🎓",
};

export default async function StartLearningPage({
  searchParams,
}: {
  searchParams: Promise<{ level?: string }>;
}) {
  const { level } = await searchParams;
  const activeLevel: PhaseId = (PHASES.map((p) => p.id) as string[]).includes(level ?? "")
    ? (level as PhaseId)
    : "beginner";

  const activePhase = getPhase(activeLevel);
  const lessons = getLessonsByPhase(activeLevel);

  return (
    <div className="min-h-screen w-full bg-soft">
      <div className="sticky top-0 z-50 border-b border-border bg-soft/85 backdrop-blur-md">
        <div className="mx-auto flex max-w-[900px] items-center justify-between px-6 py-[18px] sm:px-8">
          <Link href="/" className="flex items-center gap-2.5">
            <Logo size={30} radius={9} />
            <span className="text-[17px] font-extrabold tracking-[-0.01em] text-navy">InvestiGo</span>
          </Link>
          <Link href="/" className="text-[14px] font-semibold text-muted hover:text-navy">
            ← Back home
          </Link>
        </div>
      </div>

      <div className="mx-auto max-w-[900px] px-6 py-14 sm:px-8">
        <h1 className="mb-2.5 text-[32px] font-extrabold tracking-[-0.01em] text-navy sm:text-[38px]">
          Start Learning
        </h1>
        <p className="mb-9 text-[16px] leading-[1.6] text-muted">
          Pick a level. Every chapter is free, no account needed.
        </p>

        <div className="mb-9 flex gap-2.5 overflow-x-auto">
          {PHASES.map((phase) => {
            const isActive = phase.id === activeLevel;
            return (
              <Link
                key={phase.id}
                href={`/learn?level=${phase.id}`}
                className={clsx(
                  "flex-none rounded-full px-5 py-3 text-[14px] font-bold whitespace-nowrap transition-colors",
                  isActive ? "bg-navy text-white" : "bg-white text-muted border border-border hover:bg-bg",
                )}
              >
                {LEVEL_EMOJI[phase.id]} {phase.title}
              </Link>
            );
          })}
        </div>

        {activePhase?.subtitle && (
          <div className="mb-7 text-[14px] text-muted">{activePhase.subtitle}</div>
        )}

        <div className="flex flex-col gap-3">
          {lessons.map((lsn, i) => (
            <Link
              key={lsn.slug}
              href={`/learn/${lsn.slug}`}
              className="flex items-center gap-4 rounded-2xl border border-border bg-white px-5 py-[18px] shadow-card transition-shadow hover:shadow-card-md"
            >
              <ConceptVisual icon={getLessonVisual(lsn.slug).icon} tone={getLessonVisual(lsn.slug).tone} size="sm" />
              <div className="flex-1">
                <div className="text-[15px] font-bold text-navy">
                  {i + 1}. {lsn.title}
                </div>
                <div className="text-[12.5px] text-muted">
                  {lsn.status === "authored" ? "10-part lesson · AI quiz" : "Coming soon"}
                </div>
              </div>
              <span className="text-[18px] text-muted2">→</span>
            </Link>
          ))}
          {lessons.length === 0 && (
            <div className="rounded-2xl border border-border bg-white px-5 py-8 text-center text-[14px] text-muted">
              Chapters for this level are coming soon.
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
