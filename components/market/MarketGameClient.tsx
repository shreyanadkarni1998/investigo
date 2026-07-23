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

export function MarketGameClient() {
  const [activeLevel, setActiveLevel] = useState<Level>("beginner");
  const [openSymbol, setOpenSymbol] = useState<string | null>(null);
  const [sharesInput, setSharesInput] = useState("1");
  const [feedback, setFeedback] = useState<{ symbol: string; message: string; isError: boolean } | null>(null);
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
  }

  function handleBuy(ticker: Ticker) {
    const shares = Number(sharesInput);
    const result = buy(ticker.symbol, shares, ticker.price);
    setFeedback({
      symbol: ticker.symbol,
      isError: !result.ok,
      message: result.ok
        ? `Bought ${shares} share${shares === 1 ? "" : "s"} of ${ticker.symbol}.`
        : (result.error ?? "Something went wrong."),
    });
  }

  function handleSell(ticker: Ticker) {
    const shares = Number(sharesInput);
    const result = sell(ticker.symbol, shares, ticker.price);
    setFeedback({
      symbol: ticker.symbol,
      isError: !result.ok,
      message: result.ok
        ? `Sold ${shares} share${shares === 1 ? "" : "s"} of ${ticker.symbol}.`
        : (result.error ?? "Something went wrong."),
    });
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
          <InfoBadge icon="🎮" label="Buy & sell like a game" />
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
                      <p
                        className={clsx(
                          "mt-3 text-[13px] font-medium",
                          feedback.isError ? "text-error" : "text-green-dark",
                        )}
                      >
                        {feedback.message}
                      </p>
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
