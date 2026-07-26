"use client";

import { useState } from "react";
import { useRouter } from "next/navigation";
import clsx from "clsx";
import { FlowHeader } from "@/components/shared/FlowHeader";
import { QuizOption, type AnswerState } from "@/components/shared/QuizOption";
import { QuizFeedbackCard } from "@/components/shared/QuizFeedbackCard";
import { ConfettiBurst } from "@/components/shared/ConfettiBurst";
import { LessonBanner } from "@/components/shared/LessonBanner";
import { Button } from "@/components/ui/Button";
import type { OptionKey, PhaseId } from "@/lib/types/curriculum";
import type { LessonVisual } from "@/lib/data/lessonIcons";

export interface LessonQuizOption {
  key: OptionKey;
  label: string;
}

export interface LessonQuizQuestion {
  prompt: string;
  correctOptionKey: OptionKey;
  correctExplanation: string;
  incorrectExplanation: string;
  options: LessonQuizOption[];
}

export interface LessonConcept {
  heading: string;
  explanation: string;
  example: string;
}

export interface LessonFlowData {
  title: string;
  phaseId: PhaseId;
  visual: LessonVisual;
  learningOutcomes: string[];
  concepts: LessonConcept[];
  marketInsight: string;
  keyTakeaways: string[];
  commonMistakes: string[];
  portfolioChallenge: string;
  lessonSummary: string;
  xpReward: number;
  coinsReward: number;
  nextLessonSlug: string | null;
  quizQuestions: LessonQuizQuestion[];
}

const STAGES = [
  "outcomes",
  "concept0",
  "concept1",
  "concept2",
  "concept3",
  "insight",
  "takeaways",
  "mistakes",
  "quiz",
  "challenge",
  "summary",
  "reward",
] as const;

type Stage = (typeof STAGES)[number];

function computeProgressPct(stage: Stage, quizIndex: number, totalQuestions: number) {
  const stageIndex = STAGES.indexOf(stage);
  const totalUnits = 8 + totalQuestions + 3;
  let unit: number;
  if (stageIndex < 8) unit = stageIndex + 1;
  else if (stage === "quiz") unit = 8 + quizIndex + 1;
  else if (stage === "challenge") unit = 8 + totalQuestions + 1;
  else if (stage === "summary") unit = 8 + totalQuestions + 2;
  else unit = totalUnits;
  return Math.round((unit / totalUnits) * 100);
}

export function LessonFlowClient({ data }: { data: LessonFlowData }) {
  const router = useRouter();
  const [stageIndex, setStageIndex] = useState(0);
  const [quizIndex, setQuizIndex] = useState(0);
  const [selectedOptionKey, setSelectedOptionKey] = useState<OptionKey | null>(null);
  const [answerState, setAnswerState] = useState<AnswerState>("idle");
  const [correctCount, setCorrectCount] = useState(0);

  const stage = STAGES[stageIndex];
  const totalQuestions = data.quizQuestions.length;
  const progressPct = computeProgressPct(stage, quizIndex, totalQuestions);
  const currentQuestion = data.quizQuestions[quizIndex];

  function goNext() {
    setStageIndex((i) => Math.min(i + 1, STAGES.length - 1));
  }

  function selectOption(optionKey: OptionKey) {
    if (answerState !== "idle" || !currentQuestion) return;
    const isCorrect = optionKey === currentQuestion.correctOptionKey;
    setSelectedOptionKey(optionKey);
    setAnswerState(isCorrect ? "correct" : "wrong");
    if (isCorrect) setCorrectCount((c) => c + 1);
  }

  function tryAgain() {
    setSelectedOptionKey(null);
    setAnswerState("idle");
  }

  function continueQuiz() {
    const nextIndex = quizIndex + 1;
    if (nextIndex >= totalQuestions) {
      setStageIndex(STAGES.indexOf("challenge"));
    } else {
      setQuizIndex(nextIndex);
      setSelectedOptionKey(null);
      setAnswerState("idle");
    }
  }

  function claimReward() {
    setStageIndex(STAGES.indexOf("reward"));
  }

  return (
    <div className="flex min-h-[720px] w-full max-w-[640px] flex-col overflow-hidden rounded-[28px] bg-white shadow-elevated">
      <FlowHeader
        progressPct={progressPct}
        closeHref={`/learn?level=${data.phaseId}`}
        className="border-b border-border px-7 pb-4 pt-[22px]"
      />

      {stage === "outcomes" && (
        <StageShell banner={<LessonBanner icon={data.visual.icon} tone={data.visual.tone} height={190} />}>
          <Eyebrow tone="blue">Learning Outcomes</Eyebrow>
          <h1 className="mb-5 text-[28px] font-extrabold leading-[1.2] text-navy">What you&apos;ll learn</h1>
          <div className="mb-5 flex flex-col gap-3">
            {data.learningOutcomes.map((outcome, i) => (
              <CheckRow key={i} text={outcome} />
            ))}
          </div>
          <Spacer />
          <Button variant="navy" className="mt-6" onClick={goNext}>
            Continue
          </Button>
        </StageShell>
      )}

      {(stage === "concept0" || stage === "concept1" || stage === "concept2" || stage === "concept3") && (
        <ConceptStage
          index={["concept0", "concept1", "concept2", "concept3"].indexOf(stage) + 1}
          concept={data.concepts[["concept0", "concept1", "concept2", "concept3"].indexOf(stage)]}
          visual={data.visual}
          onContinue={goNext}
        />
      )}

      {stage === "insight" && (
        <StageShell banner={<LessonBanner icon="newspaper" tone="gold" />}>
          <Eyebrow tone="gold">Live Market Insight</Eyebrow>
          <h1 className="mb-5 text-[28px] font-extrabold leading-[1.2] text-navy">What&apos;s happening right now</h1>
          <div className="mb-5 rounded-2xl bg-navy p-6">
            <p className="m-0 text-[15px] leading-[1.7] text-white/90">📊 {data.marketInsight}</p>
          </div>
          <Spacer />
          <Button variant="navy" className="mt-6" onClick={goNext}>
            Continue
          </Button>
        </StageShell>
      )}

      {stage === "takeaways" && (
        <StageShell banner={<LessonBanner icon="shield" tone="green" />}>
          <Eyebrow tone="green">Key Takeaways</Eyebrow>
          <h1 className="mb-5 text-[28px] font-extrabold leading-[1.2] text-navy">Before you move on</h1>
          <div className="mb-5 flex flex-col gap-3">
            {data.keyTakeaways.map((t, i) => (
              <CheckRow key={i} text={t} />
            ))}
          </div>
          <Spacer />
          <Button variant="navy" className="mt-6" onClick={goNext}>
            Continue
          </Button>
        </StageShell>
      )}

      {stage === "mistakes" && (
        <StageShell banner={<LessonBanner icon="target" tone="red" />}>
          <Eyebrow tone="red">Common Mistakes</Eyebrow>
          <h1 className="mb-5 text-[28px] font-extrabold leading-[1.2] text-navy">Watch out for these</h1>
          <div className="mb-5 flex flex-col gap-3">
            {data.commonMistakes.map((m, i) => (
              <WarningRow key={i} text={m} />
            ))}
          </div>
          <Spacer />
          <Button variant="green" className="mt-6" onClick={goNext}>
            Start Quiz
          </Button>
        </StageShell>
      )}

      {stage === "quiz" && currentQuestion && (
        <StageShell>
          <Eyebrow tone="blue">
            AI Quiz · Question {quizIndex + 1} of {totalQuestions}
          </Eyebrow>
          <h1 className="mb-[22px] text-[24px] font-extrabold leading-[1.35] text-navy">{currentQuestion.prompt}</h1>
          <div className="flex flex-col gap-3">
            {currentQuestion.options.map((opt) => (
              <QuizOption
                key={opt.key}
                label={opt.label}
                onSelect={() => selectOption(opt.key)}
                disabled={answerState !== "idle"}
                isSelected={selectedOptionKey === opt.key}
                isTheCorrectOne={opt.key === currentQuestion.correctOptionKey}
                answerState={answerState}
              />
            ))}
          </div>
          {answerState !== "idle" && (
            <QuizFeedbackCard
              isCorrect={answerState === "correct"}
              body={answerState === "correct" ? currentQuestion.correctExplanation : currentQuestion.incorrectExplanation}
              ctaLabel={answerState === "correct" ? "Continue" : "Try Again"}
              onContinue={answerState === "correct" ? continueQuiz : tryAgain}
            />
          )}
          <Spacer />
        </StageShell>
      )}

      {stage === "challenge" && (
        <StageShell banner={<LessonBanner icon="contract" tone="purple" />}>
          <Eyebrow tone="purple">Portfolio Challenge</Eyebrow>
          <h1 className="mb-4 text-[28px] font-extrabold leading-[1.2] text-navy">Put it into practice</h1>
          <p className="mb-5 text-[16px] leading-[1.6] text-ink">{data.portfolioChallenge}</p>
          <div className="mb-5 flex items-start gap-3 rounded-2xl bg-bg px-5 py-[18px]">
            <span className="text-[18px]">💡</span>
            <p className="m-0 text-[14.5px] leading-[1.55] text-muted">
              Try this out on your own — grab a notebook or a free stock-tracking app and think through how you&apos;d
              apply it with real (or paper) money.
            </p>
          </div>
          <Spacer />
          <Button variant="navy" className="mt-6" onClick={goNext}>
            Continue
          </Button>
        </StageShell>
      )}

      {stage === "summary" && (
        <StageShell center>
          <div className="mb-[22px] flex h-[88px] w-[88px] items-center justify-center rounded-full bg-tint-green text-[40px]">
            📊
          </div>
          <h1 className="mb-2.5 text-[26px] font-extrabold text-navy">Lesson complete!</h1>
          <p className="mb-7 max-w-[400px] text-[16px] text-muted">
            You nailed {correctCount} of {totalQuestions} questions on your first pass. Here&apos;s what you learned:
          </p>
          <div className="mb-2 flex w-full flex-col gap-2.5 text-left">
            {data.keyTakeaways.map((t, i) => (
              <CheckRow key={i} text={t} compact />
            ))}
          </div>
          <Spacer />
          <Button variant="navy" className="mt-6" onClick={claimReward}>
            Claim Your Reward
          </Button>
        </StageShell>
      )}

      {stage === "reward" && (
        <StageShell center className="relative overflow-hidden bg-gradient-to-b from-white to-bg">
          <ConfettiBurst />
          <div className="animate-pop-in mb-[22px] flex h-[100px] w-[100px] items-center justify-center rounded-[28px] bg-gradient-to-br from-gold to-warning text-[46px] shadow-[0_12px_28px_rgba(244,180,0,0.35)]">
            🏅
          </div>
          <h1 className="mb-1.5 text-[26px] font-extrabold text-navy">Nice work!</h1>
          <p className="mb-7 text-[16px] text-muted">{data.title}</p>
          <div className="mb-2.5 flex w-full gap-3.5">
            <div className="flex-1 rounded-2xl bg-tint-blue p-[18px]">
              <div className="text-[22px] font-extrabold text-blue">+{data.xpReward} XP</div>
              <div className="mt-1 text-[12px] text-muted">Experience</div>
            </div>
            <div className="flex-1 rounded-2xl bg-tint-gold2 p-[18px]">
              <div className="text-[22px] font-extrabold text-[#92400E]">+{data.coinsReward} 🪙</div>
              <div className="mt-1 text-[12px] text-muted">Coins</div>
            </div>
          </div>
          <Spacer />
          <div className="mt-6 flex w-full flex-col gap-3">
            {data.nextLessonSlug && (
              <Button
                variant="green"
                className="w-full"
                onClick={() => router.push(`/learn/${data.nextLessonSlug}`)}
              >
                Next Lesson →
              </Button>
            )}
            <Button
              variant={data.nextLessonSlug ? "outline" : "green"}
              className="w-full"
              onClick={() => router.push(`/learn?level=${data.phaseId}`)}
            >
              Back to Chapters
            </Button>
          </div>
        </StageShell>
      )}
    </div>
  );
}

function StageShell({
  children,
  center = false,
  className,
  banner,
}: {
  children: React.ReactNode;
  center?: boolean;
  className?: string;
  banner?: React.ReactNode;
}) {
  return (
    <div className={clsx("flex flex-1 flex-col", className)}>
      {banner}
      <div className={clsx("flex flex-1 flex-col px-9 pb-7 pt-9", center && "items-center text-center")}>
        {children}
      </div>
    </div>
  );
}

function Spacer() {
  return <div className="flex-1" />;
}

const EYEBROW_TONES: Record<string, string> = {
  blue: "bg-tint-blue text-blue",
  green: "bg-tint-green text-green",
  gold: "bg-tint-gold text-[#92400E]",
  red: "bg-tint-red text-error",
  purple: "bg-tint-purple text-purple",
};

function Eyebrow({ tone, children }: { tone: keyof typeof EYEBROW_TONES; children: React.ReactNode }) {
  return (
    <div
      className={clsx(
        "mb-5 inline-flex self-start rounded-full px-3 py-1.5 text-[12px] font-bold uppercase tracking-[.04em]",
        EYEBROW_TONES[tone],
      )}
    >
      {children}
    </div>
  );
}

function CheckRow({ text, compact = false }: { text: string; compact?: boolean }) {
  return (
    <div className={clsx("flex items-start gap-3 rounded-2xl bg-bg", compact ? "px-3.5 py-3" : "px-4 py-3.5")}>
      <div className="mt-0.5 flex h-[22px] w-[22px] flex-none items-center justify-center rounded-full bg-green text-[13px] font-extrabold text-white">
        ✓
      </div>
      <p className={clsx("m-0 leading-[1.5] text-ink", compact ? "text-[14px]" : "text-[15px]")}>{text}</p>
    </div>
  );
}

function WarningRow({ text }: { text: string }) {
  return (
    <div className="flex items-start gap-3 rounded-2xl bg-tint-red px-4 py-3.5">
      <div className="mt-0.5 flex h-[22px] w-[22px] flex-none items-center justify-center rounded-full bg-error text-[13px] font-extrabold text-white">
        !
      </div>
      <p className="m-0 text-[15px] leading-[1.5] text-[#991B1B]">{text}</p>
    </div>
  );
}

function ConceptStage({
  index,
  concept,
  visual,
  onContinue,
}: {
  index: number;
  concept: LessonConcept;
  visual: LessonVisual;
  onContinue: () => void;
}) {
  return (
    <StageShell banner={<LessonBanner icon={visual.icon} tone={visual.tone} height={170} />}>
      <Eyebrow tone="blue">Concept {index} of 4</Eyebrow>
      <h1 className="mb-3.5 text-[28px] font-extrabold leading-[1.2] text-navy">{concept.heading}</h1>
      <p className="mb-4 text-[16px] leading-[1.65] text-ink">{concept.explanation}</p>
      <div className="flex items-start gap-3 rounded-2xl bg-bg px-5 py-[18px]">
        <span className="text-[18px]">💡</span>
        <p className="m-0 text-[14.5px] leading-[1.55] text-muted">
          <strong className="text-ink">Real-world example:</strong> {concept.example}
        </p>
      </div>
      <Spacer />
      <Button variant="navy" className="mt-6" onClick={onContinue}>
        Continue
      </Button>
    </StageShell>
  );
}
