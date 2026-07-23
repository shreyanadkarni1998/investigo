import lessonsData from "@/lib/data/lessons.json";
import type { Lesson, PhaseId } from "@/lib/types/curriculum";

const LESSONS = lessonsData as Lesson[];

// Only the 3 levels shown on /learn — Certification lessons stay in the data
// as locked stubs so getNextLessonSlug() below still resolves cleanly at the
// end of Advanced, but there's no public tab for them.
export const PHASES: { id: PhaseId; title: string; subtitle: string }[] = [
  { id: "beginner", title: "Beginner", subtitle: "Start here — no experience needed." },
  { id: "intermediate", title: "Intermediate", subtitle: "Go deeper into how markets actually work." },
  { id: "advanced", title: "Advanced", subtitle: "Build a real long-term investing strategy." },
];

const PHASE_ORDER: PhaseId[] = ["beginner", "intermediate", "advanced", "certification"];

export function getPhase(phaseId: PhaseId) {
  return PHASES.find((p) => p.id === phaseId);
}

export function getLessonsByPhase(phaseId: PhaseId): Lesson[] {
  return LESSONS.filter((l) => l.phaseId === phaseId).sort((a, b) => a.orderIndex - b.orderIndex);
}

export function getLessonBySlug(slug: string): Lesson | undefined {
  return LESSONS.find((l) => l.slug === slug);
}

export function getNextLessonSlug(phaseId: PhaseId, orderIndex: number): string | null {
  const next = getLessonsByPhase(phaseId).find((l) => l.orderIndex === orderIndex + 1);
  if (next) return next.status === "authored" ? next.slug : null;

  const nextPhase = PHASE_ORDER[PHASE_ORDER.indexOf(phaseId) + 1];
  if (!nextPhase) return null;
  const nextPhaseFirst = getLessonsByPhase(nextPhase).find((l) => l.orderIndex === 1);
  return nextPhaseFirst?.status === "authored" ? nextPhaseFirst.slug : null;
}
