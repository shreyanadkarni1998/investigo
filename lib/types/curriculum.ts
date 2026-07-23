export type LessonStatus = "authored" | "stub";
export type OptionKey = "a" | "b" | "c" | "d";
export type PhaseId = "beginner" | "intermediate" | "advanced" | "certification";

export interface Concept {
  heading: string;
  explanation: string;
  example: string;
}

export interface QuizOption {
  key: OptionKey;
  label: string;
}

export interface QuizQuestion {
  id: number;
  prompt: string;
  correctOptionKey: OptionKey;
  correctExplanation: string;
  incorrectExplanation: string;
  options: QuizOption[];
}

export interface LessonContent {
  learningOutcomes: string[];
  concepts: Concept[];
  marketInsight: string;
  keyTakeaways: string[];
  commonMistakes: string[];
  portfolioChallenge: string;
  lessonSummary: string;
  xpReward: number;
  coinsReward: number;
}

export interface Lesson {
  phaseId: PhaseId;
  slug: string;
  orderIndex: number;
  title: string;
  status: LessonStatus;
  content?: LessonContent;
  quizQuestions?: QuizQuestion[];
}
