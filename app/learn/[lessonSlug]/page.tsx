import { notFound } from "next/navigation";
import { getLessonBySlug, getNextLessonSlug } from "@/lib/curriculum";
import { getLessonVisual } from "@/lib/data/lessonIcons";
import { ComingSoon } from "@/components/shared/ComingSoon";
import { LessonFlowClient, type LessonFlowData } from "@/components/lesson/LessonFlowClient";

export default async function LessonFlowPage({
  params,
}: {
  params: Promise<{ lessonSlug: string }>;
}) {
  const { lessonSlug } = await params;
  const lesson = getLessonBySlug(lessonSlug);

  if (!lesson) notFound();
  if (lesson.status === "stub" || !lesson.content || !lesson.quizQuestions) {
    return <ComingSoon title={lesson.title} />;
  }

  const nextLessonSlug = getNextLessonSlug(lesson.phaseId, lesson.orderIndex);

  const data: LessonFlowData = {
    title: lesson.title,
    phaseId: lesson.phaseId,
    visual: getLessonVisual(lessonSlug),
    learningOutcomes: lesson.content.learningOutcomes,
    concepts: lesson.content.concepts,
    marketInsight: lesson.content.marketInsight,
    keyTakeaways: lesson.content.keyTakeaways,
    commonMistakes: lesson.content.commonMistakes,
    portfolioChallenge: lesson.content.portfolioChallenge,
    lessonSummary: lesson.content.lessonSummary,
    xpReward: lesson.content.xpReward,
    coinsReward: lesson.content.coinsReward,
    nextLessonSlug,
    quizQuestions: lesson.quizQuestions.map((q) => ({
      prompt: q.prompt,
      correctOptionKey: q.correctOptionKey,
      correctExplanation: q.correctExplanation,
      incorrectExplanation: q.incorrectExplanation,
      options: q.options,
    })),
  };

  return <LessonFlowClient data={data} />;
}
