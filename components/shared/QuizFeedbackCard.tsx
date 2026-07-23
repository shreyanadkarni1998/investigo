import clsx from "clsx";

interface QuizFeedbackCardProps {
  isCorrect: boolean;
  body: string;
  exampleText?: string;
  tipText?: string;
  ctaLabel: string;
  onContinue: () => void;
}

export function QuizFeedbackCard({
  isCorrect,
  body,
  exampleText,
  tipText,
  ctaLabel,
  onContinue,
}: QuizFeedbackCardProps) {
  return (
    <div
      className={clsx(
        "animate-pop-in mt-[22px] rounded-[20px] border-2 p-[22px]",
        isCorrect ? "border-[#BBF7D0] bg-tint-green" : "border-[#FECACA] bg-tint-red",
      )}
    >
      <div className="mb-3 flex items-center gap-2.5">
        <span className="text-[24px]">{isCorrect ? "🎉" : "❌"}</span>
        <span className={clsx("text-[18px] font-extrabold", isCorrect ? "text-[#166534]" : "text-[#991B1B]")}>
          {isCorrect ? "Correct!" : "Incorrect"}
        </span>
      </div>
      <p className="mb-2.5 text-[15px] leading-[1.55] text-ink">{body}</p>
      {exampleText && <p className="mb-2.5 text-[15px] leading-[1.55] text-ink">{exampleText}</p>}
      {tipText && (
        <div className="flex items-start gap-2 rounded-xl bg-white/60 px-3.5 py-3">
          <span className="text-[15px]">{isCorrect ? "✨" : "🧠"}</span>
          <p className="m-0 text-[14px] leading-[1.5] text-[#374151]">{tipText}</p>
        </div>
      )}
      <button
        type="button"
        onClick={onContinue}
        className={clsx(
          "mt-4.5 w-full cursor-pointer rounded-2xl border-none py-4 text-[16px] font-bold text-white transition-[filter] hover:brightness-95",
          isCorrect ? "bg-green" : "bg-error",
        )}
      >
        {ctaLabel}
      </button>
    </div>
  );
}
