import clsx from "clsx";

export type AnswerState = "idle" | "correct" | "wrong";

interface QuizOptionProps {
  label: string;
  onSelect: () => void;
  disabled: boolean;
  isSelected: boolean;
  isTheCorrectOne: boolean;
  answerState: AnswerState;
}

export function QuizOption({ label, onSelect, disabled, isSelected, isTheCorrectOne, answerState }: QuizOptionProps) {
  const revealed = answerState !== "idle";
  const showCorrectMark = revealed && isTheCorrectOne;
  const showWrongMark = revealed && isSelected && answerState === "wrong";

  return (
    <button
      type="button"
      onClick={onSelect}
      disabled={disabled}
      className={clsx(
        "flex w-full items-center justify-between gap-2.5 rounded-2xl border-2 px-[18px] py-4 text-left text-[15px] font-semibold transition-colors",
        !revealed && "border-border bg-white text-ink hover:border-navy/30",
        showCorrectMark && "border-green bg-tint-green text-[#166534]",
        showWrongMark && "border-error bg-tint-red text-[#991B1B]",
        revealed && !showCorrectMark && !showWrongMark && "border-border bg-white text-muted2",
        disabled && "cursor-not-allowed",
      )}
    >
      <span>{label}</span>
      {showCorrectMark && <span>✓</span>}
      {showWrongMark && <span>✕</span>}
    </button>
  );
}
