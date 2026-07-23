# InvestiGo

A free financial-education website — Next.js (App Router, TypeScript) + Tailwind CSS. No accounts, no login, no database. Every visitor can immediately browse 30 investing lessons across three levels — Beginner, Intermediate, Advanced (10 chapters each) — and take each chapter's AI-style quiz.

All lesson content (Learning Outcomes, 4 Concepts, a Market Insight, Key Takeaways, Common Mistakes, a 10-question quiz, a Portfolio Challenge prompt, and a reward screen) is baked directly into the app's code at `lib/data/lessons.json`, so it works the instant it's deployed — nothing to configure.

## 1. Setup

```bash
npm install
npm run dev
```

Open http://localhost:3000. That's it — no environment variables, no database, no accounts.

## 2. Site structure

- `/` — Landing page (product marketing, links into Start Learning and the Market game)
- `/learn` — Start Learning: Beginner / Intermediate / Advanced tabs, 10 chapters each, always open
- `/learn/[slug]` — A chapter's full lesson flow (outcomes → 4 concepts → market insight → takeaways → common mistakes → 10-question quiz → portfolio challenge → summary → reward)
- `/market` — Practice investing game: browse real-brand tickers (VOO, QQQ, AAPL, TSLA, COIN, etc.) grouped by Beginner/Intermediate/Advanced, and buy/sell against $10,000 in practice cash
- `/about` — About page

## 3. Editing lesson content

Everything lives in `lib/data/lessons.json`, one object per lesson (`phaseId`, `slug`, `orderIndex`, `title`, `status`, and for authored lessons a `content` object plus `quizQuestions`). Edit that file directly and restart the dev server — no migrations, no seeding, no build step beyond `npm run dev` / `npm run build`.

`lib/curriculum.ts` exposes the read helpers the pages use: `getLessonsByPhase`, `getLessonBySlug`, `getNextLessonSlug`.

Market game tickers live in `lib/data/market.ts` (symbol, name, level, price, day change %, sparkline, blurb) — edit that array to add/change tickers. Prices are a fixed illustrative snapshot, not a live feed.

## 4. Deploying (Netlify)

This is a standard Next.js app with no server-side secrets or database, so it deploys to Netlify (or Vercel, or any Next.js-compatible host) with zero configuration:

1. Push this repo to GitHub/GitLab/Bitbucket.
2. In Netlify: **Add new site → Import an existing project**, pick the repo.
3. Build command: `npm run build`. Netlify auto-detects the Next.js plugin — no environment variables needed.
4. Deploy. There's nothing else to configure.

## 5. Completed functionality

- **Start Learning**: `/learn` with Beginner / Intermediate / Advanced tabs, each always showing its 10 chapters — no locking, no login
- **Lesson Flow**: all 30 lessons fully authored — outcomes → 4 concepts (explanation + real-world example) → market insight → key takeaways → common mistakes → 10-question quiz (select/lock/feedback, retry-on-wrong) → portfolio challenge (descriptive practice prompt) → summary → reward (XP/coins/badge/confetti) → link to the next chapter or back to the chapter list
- **Market game**: `/market` — real-brand tickers grouped by level, each with a mock price/change/sparkline; buy and sell against $10,000 in practice cash; portfolio (cash, holdings, total value, gain/loss) persists per-browser via `localStorage` — no account needed, resets with one click
- Responsive layout, verified via real browser automation (desktop + the in-flow lesson card at mobile width)
- Zero backend: no database, no accounts, no environment variables — fully static-data-driven

## 6. Known limitations

- **Certification phase** (5 cumulative exam-style lessons) is not included — the site only covers Beginner/Intermediate/Advanced, per current scope.
- **No accounts** means no saved progress, streaks, XP totals, or portfolio across visits — every chapter and its reward screen are self-contained per visit, by design.
- **Portfolio Challenge** stages inside lessons are descriptive practice prompts, not linked to the `/market` game's buy/sell — the two features are separate.
- **Market game data is dummy/mock** — real tickers, fixed illustrative prices, not a live feed, not investment advice. Portfolio state lives in the browser's `localStorage`, so it's per-device and disappears if storage is cleared.
- The `supabase/` directory contains this project's original database schema and seed SQL from an earlier account-based version of the app. It's no longer used at runtime and can be deleted safely — the same lesson content now lives in `lib/data/lessons.json`.
