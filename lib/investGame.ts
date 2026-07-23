"use client";

import { useCallback, useSyncExternalStore } from "react";

const STORAGE_KEY = "investigo-game-v1";
export const STARTING_CASH = 10000;

export interface Holding {
  shares: number;
  avgCost: number;
}

export interface Portfolio {
  cash: number;
  holdings: Record<string, Holding>;
}

const DEFAULT_PORTFOLIO: Portfolio = { cash: STARTING_CASH, holdings: {} };

function readStoredPortfolio(): Portfolio {
  if (typeof window === "undefined") return DEFAULT_PORTFOLIO;
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY);
    if (!raw) return DEFAULT_PORTFOLIO;
    const parsed = JSON.parse(raw);
    if (typeof parsed?.cash !== "number" || typeof parsed?.holdings !== "object") return DEFAULT_PORTFOLIO;
    return parsed;
  } catch {
    return DEFAULT_PORTFOLIO;
  }
}

// Module-level cache backing useSyncExternalStore — the store React reads
// (getSnapshot) and the store the browser persists to (localStorage) must be
// the same reference so React sees a change only when the data actually
// changed, not on every render.
let cachedPortfolio: Portfolio | null = null;
const listeners = new Set<() => void>();

function getSnapshot(): Portfolio {
  if (cachedPortfolio === null) cachedPortfolio = readStoredPortfolio();
  return cachedPortfolio;
}

function getServerSnapshot(): Portfolio {
  return DEFAULT_PORTFOLIO;
}

function subscribe(callback: () => void) {
  listeners.add(callback);
  return () => listeners.delete(callback);
}

function commit(next: Portfolio) {
  cachedPortfolio = next;
  window.localStorage.setItem(STORAGE_KEY, JSON.stringify(next));
  listeners.forEach((listener) => listener());
}

export interface TradeResult {
  ok: boolean;
  error?: string;
}

// Client-only practice-trading game state, persisted to localStorage. There
// are no accounts, so this is per-browser, not shared across devices.
export function useInvestGame() {
  const portfolio = useSyncExternalStore(subscribe, getSnapshot, getServerSnapshot);

  const buy = useCallback((symbol: string, shares: number, price: number): TradeResult => {
    const current = getSnapshot();
    if (!(shares > 0)) return { ok: false, error: "Enter a valid number of shares." };
    const cost = shares * price;
    if (cost > current.cash) return { ok: false, error: "Not enough practice cash for that trade." };

    const existing = current.holdings[symbol];
    const totalShares = (existing?.shares ?? 0) + shares;
    const totalCost = (existing ? existing.avgCost * existing.shares : 0) + cost;
    commit({
      cash: current.cash - cost,
      holdings: {
        ...current.holdings,
        [symbol]: { shares: totalShares, avgCost: totalCost / totalShares },
      },
    });
    return { ok: true };
  }, []);

  const sell = useCallback((symbol: string, shares: number, price: number): TradeResult => {
    const current = getSnapshot();
    if (!(shares > 0)) return { ok: false, error: "Enter a valid number of shares." };
    const existing = current.holdings[symbol];
    if (!existing || existing.shares < shares) {
      return { ok: false, error: "You don't own that many shares." };
    }

    const proceeds = shares * price;
    const remainingShares = existing.shares - shares;
    const nextHoldings = { ...current.holdings };
    if (remainingShares <= 0) delete nextHoldings[symbol];
    else nextHoldings[symbol] = { shares: remainingShares, avgCost: existing.avgCost };

    commit({ cash: current.cash + proceeds, holdings: nextHoldings });
    return { ok: true };
  }, []);

  const reset = useCallback(() => {
    commit(DEFAULT_PORTFOLIO);
  }, []);

  return { portfolio, buy, sell, reset };
}
