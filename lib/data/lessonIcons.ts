import type { IconName } from "@/components/icons/InvestingIcons";

export type IconTone = "blue" | "green" | "gold" | "purple" | "red";

export interface LessonVisual {
  icon: IconName;
  tone: IconTone;
}

// One representative illustration per lesson, reused across its 4 concept
// stages so every lesson has a visual anchor without needing a bespoke
// diagram per concept.
export const LESSON_VISUALS: Record<string, LessonVisual> = {
  // Beginner
  "what-is-investing": { icon: "growth", tone: "green" },
  stocks: { icon: "building", tone: "blue" },
  etfs: { icon: "basket", tone: "gold" },
  "mutual-funds": { icon: "pie", tone: "purple" },
  "risk-vs-return": { icon: "scale", tone: "red" },
  "compound-interest": { icon: "coins", tone: "gold" },
  diversification: { icon: "shield", tone: "blue" },
  "market-orders": { icon: "contract", tone: "purple" },
  "bull-vs-bear-markets": { icon: "bullbear", tone: "green" },
  "reading-stock-charts": { icon: "candlestick", tone: "blue" },

  // Intermediate
  "financial-statements": { icon: "document", tone: "blue" },
  valuation: { icon: "target", tone: "purple" },
  "pe-ratio": { icon: "magnifier", tone: "gold" },
  "market-capitalization": { icon: "building", tone: "blue" },
  "dividend-investing": { icon: "payout", tone: "green" },
  "sector-rotation": { icon: "rebalance", tone: "purple" },
  "economic-indicators": { icon: "newspaper", tone: "blue" },
  inflation: { icon: "piggybank", tone: "red" },
  "interest-rates": { icon: "scale", tone: "gold" },
  "portfolio-allocation": { icon: "pie", tone: "green" },

  // Advanced
  "fundamental-analysis": { icon: "magnifier", tone: "blue" },
  "technical-analysis": { icon: "candlestick", tone: "purple" },
  "behavioral-finance": { icon: "lightbulb", tone: "gold" },
  "options-basics": { icon: "contract", tone: "red" },
  taxes: { icon: "document", tone: "gold" },
  "dollar-cost-averaging": { icon: "calendar", tone: "blue" },
  "value-investing": { icon: "target", tone: "green" },
  "growth-investing": { icon: "growth", tone: "purple" },
  "portfolio-rebalancing": { icon: "rebalance", tone: "blue" },
  "long-term-wealth-building": { icon: "shield", tone: "green" },
};

export function getLessonVisual(slug: string): LessonVisual {
  return LESSON_VISUALS[slug] ?? { icon: "lightbulb", tone: "blue" };
}
