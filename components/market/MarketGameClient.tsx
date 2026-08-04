"use client";

import { useState } from "react";
import Link from "next/link";
import clsx from "clsx";
import { Logo } from "@/components/marketing/Logo";
import { Button } from "@/components/ui/Button";
import { TICKERS, getTickersByLevel, type Ticker, type TickerColor } from "@/lib/data/market";
import { useInvestGame, STARTING_CASH } from "@/lib/investGame";

type Level = Ticker["level"];

const COLOR_STYLES: Record<TickerColor, { card: string; icon: string }> = {
  blue: { card: "bg-tint-blue", icon: "bg-white text-blue" },
  green: { card: "bg-tint-green", icon: "bg-white text-green-dark" },
  gold: { card: "bg-tint-gold2", icon: "bg-white text-[#92400E]" },
  purple: { card: "bg-tint-purple", icon: "bg-white text-purple" },
  red: { card: "bg-tint-red", icon: "bg-white text-error" },
};

const LEVELS: { id: Level; title: string; emoji: string }[] = [
  { id: "beginner", title: "Beginner", emoji: "🌱" },
  { id: "intermediate", title: "Intermediate", emoji: "📈" },
  { id: "advanced", title: "Advanced", emoji: "🚀" },
];

const FEATURED = [
  { symbol: "AAPL", icon: "🍎" },
  { symbol: "TSLA", icon: "🚗" },
  { symbol: "AMZN", icon: "📦" },
  { symbol: "NVDA", icon: "🎮" },
  { symbol: "COIN", icon: "🪙" },
  { symbol: "VOO", icon: "🏦" },
];

function formatUSD(n: number) {
  return n.toLocaleString("en-US", { style: "currency", currency: "USD", minimumFractionDigits: 2 });
}

function MiniSparkline({ points, up }: { points: number[]; up: boolean }) {
  const min = Math.min(...points);
  const max = Math.max(...points);
  const range = max - min || 1;
  const w = 80;
  const h = 28;
  const coords = points
    .map((p, i) => `${(i / (points.length - 1)) * w},${h - ((p - min) / range) * h}`)
    .join(" ");
  return (
    <svg viewBox={`0 0 ${w} ${h}`} className="h-7 w-20 flex-none">
      <polyline
        points={coords}
        fill="none"
        stroke={up ? "#22C55E" : "#EF4444"}
        strokeWidth="2"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
    </svg>
  );
}

// Simulates what happens one day after a trade, using the ticker's own
// changePct as the next move — same real, well-known tickers, so a diversified
// ETF (VOO/QQQ) and a volatile single stock (TSLA/COIN/etc.) teach different lessons.
type Outcome = {
  symbol: string;
  amount: number;
  nextPrice: number;
  verdict: string;
  why: string;
} | null;

function evaluateTrade(ticker: Ticker, action: "buy" | "sell", shares: number) {
  const nextPrice = ticker.price * (1 + ticker.changePct / 100);
  const amount = shares * (nextPrice - ticker.price);
  const wentUp = ticker.changePct >= 0;
  const isDiversified = ticker.symbol === "VOO" || ticker.symbol === "QQQ";
  const isVolatile = Math.abs(ticker.changePct) >= 2;

  if (action === "buy") {
    return wentUp
      ? {
          nextPrice,
          amount,
          verdict: "✅ Good decision — a profit",
          why: isDiversified
            ? `${ticker.symbol} moved up ${ticker.changePct}% the next day. Because it's spread across hundreds of companies, a diversified fund like this is a reasonable buy on most days.`
            : isVolatile
              ? `${ticker.symbol} moved up ${ticker.changePct}% the next day — but stocks like this swing hard in both directions. This time it worked in your favor.`
              : `${ticker.symbol} moved up ${ticker.changePct}% the next day, adding to what you bought.`,
        }
      : {
          nextPrice,
          amount,
          verdict: "⚠️ A rough start",
          why: isDiversified
            ? `${ticker.symbol} dipped ${ticker.changePct}% the next day. A single down day rarely changes the long-term case for a diversified fund — the question is whether you can hold through it.`
            : `${ticker.symbol} dipped ${ticker.changePct}% the next day. Individual stocks move more than diversified funds, so short-term dips are more common here.`,
        };
  }

  // sell
  return wentUp
    ? {
        nextPrice,
        amount,
        verdict: "❌ Missed opportunity",
        why: isDiversified
          ? `${ticker.symbol} rose ${ticker.changePct}% right after you sold. Selling a diversified, long-term holding on a single day's move usually costs more upside than it saves in "safety."`
          : `${ticker.symbol} rose ${ticker.changePct}% right after you sold — you exited before the gain.`,
      }
    : {
        nextPrice,
        amount,
        verdict: "✅ Good decision — avoided a decline",
        why: `${ticker.symbol} fell ${ticker.changePct}% the next day, so selling protected you from that drop. Just remember: reacting to one day's move isn't usually a repeatable strategy.`,
      };
}

export function MarketGameClient() {
  const [activeLevel, setActiveLevel] = useState<Level>("beginner");
  const [openSymbol, setOpenSymbol] = useState<string | null>(null);
  const [sharesInput, setSharesInput] = useState("1");
  const [feedback, setFeedback] = useState<{ symbol: string; message: string; isError: boolean } | null>(null);
  const [outcome, setOutcome] = useState<Outcome>(null);
  const { portfolio, buy, sell, reset } = useInvestGame();

  const tickers = getTickersByLevel(activeLevel);

  const holdingsValue = Object.entries(portfolio.holdings).reduce((sum, [symbol, h]) => {
    const ticker = TICKERS.find((t) => t.symbol === symbol);
    return sum + (ticker ? ticker.price * h.shares : 0);
  }, 0);
  const totalValue = portfolio.cash + holdingsValue;
  const gainLoss = totalValue - STARTING_CASH;
  const gainLossPct = (gainLoss / STARTING_CASH) * 100;

  function openTrade(symbol: string) {
    setOpenSymbol(openSymbol === symbol ? null : symbol);
    setSharesInput("1");
    setFeedback(null);
    setOutcome(null);
  }

  function handleBuy(ticker: Ticker) {
    const shares = Number(sharesInput);
    const result = buy(ticker.symbol, shares, ticker.price);
    if (!result.ok) {
      setFeedback({ symbol: ticker.symbol, isError: true, message: result.error ?? "Something went wrong." });
      setOutcome(null);
      return;
    }
    setFeedback(null);
    setOutcome({ symbol: ticker.symbol, ...evaluateTrade(ticker, "buy", shares) });
  }

  function handleSell(ticker: Ticker) {
    const shares = Number(sharesInput);
    const result = sell(ticker.symbol, shares, ticker.price);
    if (!result.ok) {
      setFeedback({ symbol: ticker.symbol, isError: true, message: result.error ?? "Something went wrong." });
      setOutcome(null);
      return;
    }
    setFeedback(null);
    setOutcome({ symbol: ticker.symbol, ...evaluateTrade(ticker, "sell", shares) });
  }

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
        <h1 className="mb-2.5 text-[32px] font-extrabold tracking-[-0.01em] text-navy sm:text-[38px]">Market</h1>
        <p className="mb-6 text-[16px] leading-[1.6] text-muted">
          Practice investing with {formatUSD(STARTING_CASH)} in game money — real brands, zero risk.
          <br className="hidden sm:block" />
          No account, no real money, no strings attached. Just pick a stock, buy, sell, and see how you&apos;d
          really do.
        </p>

        <div className="mb-9 flex flex-wrap gap-3">
          <InfoBadge icon="🏦" label="Real brands, practice cash" />
          <InfoBadge icon="🎮" label="Buy &amp; sell like a game" />
          <InfoBadge icon="📊" label="Dummy prices, updated for the demo" />
        </div>

        <div className="mb-9 rounded-2xl border border-border bg-white p-6 shadow-card">
          <div className="mb-4 flex flex-wrap items-center justify-between gap-3">
            <div className="text-[13px] font-bold uppercase tracking-[.04em] text-muted">Your Practice Portfolio</div>
            <button
              type="button"
              onClick={reset}
              className="text-[13px] font-semibold text-muted underline hover:text-navy"
            >
              Reset game
            </button>
          </div>
          <div className="grid grid-cols-2 gap-4 sm:grid-cols-4">
            <SummaryStat label="Cash" value={formatUSD(portfolio.cash)} />
            <SummaryStat label="Holdings" value={formatUSD(holdingsValue)} />
            <SummaryStat label="Total Value" value={formatUSD(totalValue)} />
            <SummaryStat
              label="Gain / Loss"
              value={`${gainLoss >= 0 ? "+" : ""}${formatUSD(gainLoss)}`}
              tone={gainLoss >= 0 ? "up" : "down"}
              sub={`${gainLossPct >= 0 ? "+" : ""}${gainLossPct.toFixed(1)}%`}
            />
          </div>

          {Object.keys(portfolio.holdings).length > 0 && (
            <div className="mt-5 flex flex-col gap-2 border-t border-border pt-4">
              {Object.entries(portfolio.holdings).map(([symbol, h]) => {
                const ticker = TICKERS.find((t) => t.symbol === symbol);
                if (!ticker) return null;
                const value = ticker.price * h.shares;
                const costBasis = h.avgCost * h.shares;
                const pl = value - costBasis;
                return (
                  <div key={symbol} className="flex items-center justify-between text-[13px]">
                    <span className="font-bold text-navy">
                      {symbol} <span className="font-normal text-muted">· {h.shares} sh</span>
                    </span>
                    <span className="font-semibold text-ink">{formatUSD(value)}</span>
                    <span className={clsx("font-bold", pl >= 0 ? "text-green-dark" : "text-error")}>
                      {pl >= 0 ? "+" : ""}
                      {formatUSD(pl)}
                    </span>
                  </div>
                );
              })}
            </div>
          )}
        </div>

        <div className="mb-9">
          <div className="mb-3 text-[13px] font-bold uppercase tracking-[.04em] text-muted">Featured brands</div>
          <div className="flex gap-3 overflow-x-auto pb-2">
            {FEATURED.map((f) => {
              const ticker = TICKERS.find((t) => t.symbol === f.symbol);
              if (!ticker) return null;
              return (
                <button
                  key={f.symbol}
                  type="button"
                  onClick={() => {
                    setActiveLevel(ticker.level);
                    openTrade(ticker.symbol);
                  }}
                  className={clsx(
                    "flex flex-none items-center gap-2.5 rounded-2xl border border-border px-4 py-3 shadow-card hover:shadow-card-md",
                    COLOR_STYLES[ticker.color].card,
                  )}
                >
                  <span className="text-[20px]">{f.icon}</span>
                  <div className="text-left">
                    <div className="text-[12.5px] font-bold text-navy">{ticker.name}</div>
                    <div className="text-[11px] text-muted">{ticker.symbol}</div>
                  </div>
                </button>
              );
            })}
          </div>
        </div>

        <div className="mb-6 flex gap-2.5 overflow-x-auto">
          {LEVELS.map((lvl) => (
            <button
              key={lvl.id}
              type="button"
              onClick={() => setActiveLevel(lvl.id)}
              className={clsx(
                "flex-none rounded-full px-5 py-3 text-[14px] font-bold whitespace-nowrap transition-colors",
                activeLevel === lvl.id
                  ? "bg-navy text-white"
                  : "bg-white text-muted border border-border hover:bg-bg",
              )}
            >
              {lvl.emoji} {lvl.title}
            </button>
          ))}
        </div>

        <div className="flex flex-col gap-3">
          {tickers.map((ticker) => {
            const holding = portfolio.holdings[ticker.symbol];
            const isOpen = openSymbol === ticker.symbol;
            const up = ticker.changePct >= 0;
            const estCost = Number(sharesInput || "0") * ticker.price;

            return (
              <div
                key={ticker.symbol}
                className={clsx("rounded-2xl border border-border shadow-card", COLOR_STYLES[ticker.color].card)}
              >
                <button
                  type="button"
                  onClick={() => openTrade(ticker.symbol)}
                  className="flex w-full items-center gap-4 px-5 py-[18px] text-left"
                >
                  <div
                    className={clsx(
                      "flex h-11 w-11 flex-none items-center justify-center rounded-full text-[13px] font-extrabold shadow-card",
                      COLOR_STYLES[ticker.color].icon,
                    )}
                  >
                    {ticker.symbol.slice(0, 2)}
                  </div>
                  <div className="flex-1">
                    <div className="text-[15px] font-bold text-navy">
                      {ticker.symbol} <span className="font-normal text-muted">· {ticker.name}</span>
                    </div>
                    <div className="text-[12.5px] text-muted">{ticker.blurb}</div>
                    {holding && (
                      <div className="mt-1 text-[12px] font-semibold text-blue">You own {holding.shares} sh</div>
                    )}
                  </div>
                  <MiniSparkline points={ticker.sparkline} up={up} />
                  <div className="w-[84px] flex-none text-right">
                    <div className="text-[15px] font-bold text-navy">{formatUSD(ticker.price)}</div>
                    <div className={clsx("text-[12px] font-bold", up ? "text-green-dark" : "text-error")}>
                      {up ? "+" : ""}
                      {ticker.changePct}%
                    </div>
                  </div>
                </button>

                {isOpen && (
                  <div className="border-t border-border px-5 py-4">
                    <div className="flex items-center gap-3">
                      <label className="text-[13px] font-semibold text-muted" htmlFor={`shares-${ticker.symbol}`}>
                        Shares
                      </label>
                      <input
                        id={`shares-${ticker.symbol}`}
                        type="number"
                        min="1"
                        step="1"
                        value={sharesInput}
                        onChange={(e) => setSharesInput(e.target.value)}
                        className="w-24 rounded-xl border border-border px-3 py-2 text-[14px] font-semibold text-ink outline-none focus:border-blue"
                      />
                      <span className="text-[13px] text-muted">
                        ≈ {formatUSD(Number.isFinite(estCost) ? estCost : 0)}
                      </span>
                    </div>

                    {feedback && feedback.symbol === ticker.symbol && (
                      <p className="mt-3 text-[13px] font-medium text-error">{feedback.message}</p>
                    )}

                    <div className="mt-4 flex gap-3">
                      <Button variant="green" className="flex-1" onClick={() => handleBuy(ticker)}>
                        Buy
                      </Button>
                      <Button
                        variant="outline"
                        className="flex-1"
                        onClick={() => handleSell(ticker)}
                        disabled={!holding || holding.shares === 0}
                      >
                        Sell
                      </Button>
                    </div>

                    {outcome && outcome.symbol === ticker.symbol && (
                      <div
                        className={clsx(
                          "mt-4 rounded-2xl border p-4",
                          outcome.amount >= 0 ? "border-green/30 bg-tint-green" : "border-error/30 bg-tint-red",
                        )}
                      >
                        <div
                          className={clsx(
                            "mb-1.5 text-[13px] font-extrabold",
                            outcome.amount >= 0 ? "text-green-dark" : "text-error",
                          )}
                        >
                          {outcome.verdict}
                        </div>
                        <p className="text-[13px] leading-[1.5] text-ink">
                          One day later, {outcome.symbol} moved to {formatUSD(outcome.nextPrice)} — that trade is
                          worth {formatUSD(Math.abs(outcome.amount))} {outcome.amount >= 0 ? "more" : "less"} than
                          the day you made it.
                        </p>
                        <p className="mt-2 rounded-xl bg-white/60 px-3 py-2 text-[12.5px] leading-[1.5] text-purple">
                          🤖 {outcome.why}
                        </p>
                      </div>
                    )}
                  </div>
                )}
              </div>
            );
          })}
        </div>

        <p className="mt-9 text-center text-[12.5px] leading-[1.6] text-muted2">
          Practice game only — dummy prices, not real-time data, not investment advice. No real money is ever
          involved.
        </p>
      </div>
    </div>
  );
}

function SummaryStat({
  label,
  value,
  tone,
  sub,
}: {
  label: string;
  value: string;
  tone?: "up" | "down";
  sub?: string;
}) {
  return (
    <div>
      <div className="text-[11.5px] font-semibold text-muted">{label}</div>
      <div
        className={clsx(
          "text-[18px] font-extrabold",
          tone === "up" && "text-green-dark",
          tone === "down" && "text-error",
          !tone && "text-navy",
        )}
      >
        {value}
      </div>
      {sub && <div className="text-[11.5px] font-semibold text-muted">{sub}</div>}
    </div>
  );
}

function InfoBadge({ icon, label }: { icon: string; label: string }) {
  return (
    <div className="flex items-center gap-2 rounded-full border border-border bg-white px-4 py-2 shadow-card">
      <span className="text-[15px]">{icon}</span>
      <span className="text-[12.5px] font-semibold text-navy">{label}</span>
    </div>
  );
}
