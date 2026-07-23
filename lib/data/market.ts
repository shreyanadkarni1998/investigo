import type { PhaseId } from "@/lib/types/curriculum";

// Dummy/practice market data — a fixed illustrative snapshot, not a live feed.
// Real, well-known tickers are used so the practice game feels tangible, but
// prices and % moves here are hand-set sample values, not real-time quotes.
export type TickerColor = "blue" | "green" | "gold" | "purple" | "red";

export interface Ticker {
  symbol: string;
  name: string;
  level: Exclude<PhaseId, "certification">;
  price: number;
  changePct: number;
  blurb: string;
  sparkline: number[];
  color: TickerColor;
}

export const TICKERS: Ticker[] = [
  {
    symbol: "VOO",
    name: "Vanguard S&P 500 ETF",
    level: "beginner",
    price: 542.18,
    changePct: 0.8,
    blurb: "Owns a slice of the 500 largest U.S. companies in one trade.",
    sparkline: [500, 508, 505, 515, 512, 522, 530, 526, 536, 542],
    color: "blue",
  },
  {
    symbol: "QQQ",
    name: "Invesco QQQ Trust",
    level: "beginner",
    price: 486.9,
    changePct: 0.5,
    blurb: "Tracks the Nasdaq-100 — mostly large tech companies.",
    sparkline: [455, 462, 458, 468, 465, 474, 470, 480, 478, 487],
    color: "purple",
  },
  {
    symbol: "AAPL",
    name: "Apple",
    level: "beginner",
    price: 228.4,
    changePct: 1.2,
    blurb: "Makes the iPhone, Mac, and a large services business.",
    sparkline: [210, 214, 212, 218, 216, 221, 219, 224, 226, 228],
    color: "gold",
  },
  {
    symbol: "MSFT",
    name: "Microsoft",
    level: "beginner",
    price: 421.9,
    changePct: 0.3,
    blurb: "Windows, Office, Azure cloud, and a big AI push.",
    sparkline: [402, 406, 404, 410, 408, 414, 412, 417, 419, 422],
    color: "green",
  },
  {
    symbol: "TSLA",
    name: "Tesla",
    level: "intermediate",
    price: 248.5,
    changePct: -0.6,
    blurb: "Electric vehicles and energy storage — known for big swings.",
    sparkline: [268, 262, 266, 258, 260, 252, 255, 249, 251, 248],
    color: "red",
  },
  {
    symbol: "AMZN",
    name: "Amazon",
    level: "intermediate",
    price: 186.3,
    changePct: 1.5,
    blurb: "E-commerce plus AWS, one of the largest cloud platforms.",
    sparkline: [172, 175, 173, 178, 176, 181, 179, 183, 184, 186],
    color: "gold",
  },
  {
    symbol: "NVDA",
    name: "Nvidia",
    level: "intermediate",
    price: 132.8,
    changePct: 2.4,
    blurb: "Makes the chips powering most modern AI systems.",
    sparkline: [110, 114, 112, 119, 116, 123, 121, 127, 129, 133],
    color: "green",
  },
  {
    symbol: "DIS",
    name: "Disney",
    level: "intermediate",
    price: 112.4,
    changePct: -0.3,
    blurb: "Movies, theme parks, and streaming (Disney+).",
    sparkline: [118, 116, 117, 114, 115, 112, 113, 111, 112, 112],
    color: "blue",
  },
  {
    symbol: "ARKK",
    name: "ARK Innovation ETF",
    level: "advanced",
    price: 52.3,
    changePct: 3.1,
    blurb: "A concentrated bet on disruptive, high-growth companies.",
    sparkline: [42, 44, 43, 46, 45, 48, 47, 50, 51, 52],
    color: "purple",
  },
  {
    symbol: "COIN",
    name: "Coinbase",
    level: "advanced",
    price: 214.6,
    changePct: 4.2,
    blurb: "A crypto exchange — price often tracks bitcoin sentiment.",
    sparkline: [178, 184, 180, 190, 186, 196, 192, 202, 206, 215],
    color: "blue",
  },
  {
    symbol: "PLTR",
    name: "Palantir",
    level: "advanced",
    price: 38.9,
    changePct: 2.8,
    blurb: "Data-analytics software for governments and enterprises.",
    sparkline: [31, 32, 31.5, 33, 32.5, 34.5, 34, 36, 37, 39],
    color: "purple",
  },
  {
    symbol: "SOFI",
    name: "SoFi Technologies",
    level: "advanced",
    price: 9.85,
    changePct: -1.4,
    blurb: "A fast-growing but still-unprofitable online bank.",
    sparkline: [11.2, 10.9, 11, 10.6, 10.7, 10.2, 10.3, 9.9, 10, 9.85],
    color: "green",
  },
];

export function getTickersByLevel(level: Ticker["level"]) {
  return TICKERS.filter((t) => t.level === level);
}

export function getTickerBySymbol(symbol: string) {
  return TICKERS.find((t) => t.symbol === symbol);
}
