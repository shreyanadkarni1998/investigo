# Handoff: InvestiGo — Financial Education Platform

## Overview
InvestiGo is an AI-first financial education platform ("Duolingo meets E*TRADE meets Headway") that teaches beginners to invest through interactive lessons, an AI tutor, gamification, and virtual market simulations using $1,000 in virtual money and live-style stock prices. This is an education product — **not** a real trading platform.

## About the Design Files
The `.dc.html` files in this bundle are **design references** built in an HTML prototyping tool (Design Components) — they show intended layout, copy, states, and interaction logic, but are not production code to copy verbatim. Each file is a self-contained web-component-flavored document with inline styles and a small JS "logic class" driving state (quiz answers, onboarding steps, toggles, etc.) — treat that JS as a spec for the state machine, not literal code to port.

**Your task:** recreate these designs in the target codebase's existing environment (React Native / SwiftUI / Flutter / web React, whichever this project already uses) following its established component patterns, navigation, and design-token system. If no codebase exists yet, choose the framework best suited to "responsive website + iOS-first mobile app" (e.g., React + React Native, or Next.js + Expo) and implement fresh.

Mobile screens were designed at a **440px-wide mobile viewport** centered on a light gray page background — treat 440px as the design reference frame for phone screens, not a hard constraint (real device widths vary). Desktop-only screens (Landing Page, About) were designed full-width/responsive.

## Fidelity
**High-fidelity.** Colors, type, spacing, copy, and icons are final-intent. Emoji are used as placeholder iconography/illustration throughout (📈 🔥 🏅 etc.) and stand in for a custom icon/illustration set — flag these for replacement with real brand illustrations and an icon library, not literal emoji, in production. Any element labeled "illustration:" in a dashed placeholder box is a stand-in for real artwork to be commissioned/sourced.

## Screens / Views

### 1. Landing Page (`InvestiGo Landing Page.dc.html`)
Marketing site, desktop-first responsive, max-width ~1200px content, `#FAFAFA` background.
- **Nav bar**: logo mark (30×30px rounded-9px square, gradient `#22C55E → #3B82F6`, white "I") + wordmark "InvestiGo" (17px/800 `#0A2540`). Links: Features, How it works (→ About page), FAQ. Right side: "Log in" (→ Login page) + "Start Learning Free" pill button (`#0A2540` bg, white text, 12px radius).
- **Hero**: large headline "Learn Investing Without Risk." (~52px/800, `#0A2540`), subhead "Practice with $1,000 virtual money while learning from AI." (`#6B7280`), primary CTA "Start Learning Free" (green `#22C55E`, white text, 14px radius, shadow), secondary "Watch Demo" (outline/text style). Right side: phone mockup illustration placeholder with a floating stat card (portfolio value + sparkline) and a floating achievement badge, both with soft drop shadows and a slow float animation (`@keyframes floatSlow`, 4s ease-in-out infinite).
- **Trust section**: row of feature chips/icons — Live Stock Market Data, AI Tutor, Gamified Learning, Virtual Portfolio, Certifications, Real Investing Skills.
- **Problem section**: "Why most people never start investing" — 4 cards: Fear of losing money, Information overload, Financial jargon, No practical experience.
- **Solution section**: "How we solve it" — AI lessons, Interactive quizzes, Virtual investing, Daily challenges, Live market practice, Certificates.
- **Feature cards grid**: AI Teacher, Virtual Portfolio, Daily Games, Certifications, Achievements, Real Market Data, Progress Tracking, Learning Paths — each a white rounded card with icon, title, 1-line description.
- **Learning Journey Timeline**: Beginner → Intermediate → Advanced → Certified Investor, horizontal stepper.
- **Testimonials**: quote cards.
- **Mission section** (`id="mission"`, replaces a former pricing section): pill badge "💚 Free for everyone, forever", headline "InvestiGo is 100% free.", body copy about building an economy where everyone learns to invest without fear. **No pricing tiers exist in this design — do not reintroduce a pricing page/section.**
- **FAQ**: accordion-style Q&A.
- **Footer**: dark `#0A2540` background. 3-column grid: (1) logo + tagline, (2) Product links (Features, Certifications), (3) Company links (About → About page, Careers, Blog). **No Legal column** — omit Privacy/Terms/Disclosures links entirely, this was intentionally removed. Bottom bar: "Made for people learning to invest, one lesson at a time." and, centered below it, "Created by Shreya Girish Nadkarni" (12px, `#64748B`).

### 2. About Page (`InvestiGo About.dc.html`)
Simple content page, `#FAFAFA` background, max-width 720–760px centered column.
- Top nav: logo (links home) + "← Back to home" link.
- Hero: pill badge "🌱 About InvestiGo", H1 "Learn before you invest." (42px/800).
- Body copy (exact, from product spec): explains the fear-of-investing problem, the "learn before you invest" philosophy, the $1,000 virtual money mechanic, learning-from-mistakes via AI explanations, and who it's for. One paragraph is styled as a pull-quote callout (20px/700 `#0A2540` on `#EFF6FF` background, 16px radius).
- Mission block: dark `#0A2540` card, "OUR MISSION" eyebrow label, large white mission statement.
- CTA: centered "Start Learning Free" button → Onboarding.

### 3. Login / Signup (`InvestiGo Login.dc.html`)
Centered card (max-width 420px) on a dark radial-gradient navy background (`#0A2540`).
- Logo mark, "Welcome to InvestiGo", subcopy "Free for everyone. Learn investing without fear."
- Two OAuth buttons: "Continue with Google", "Continue with Apple" (outlined, white bg).
- "OR" divider.
- Email + Password fields (rounded 12px inputs, `#E5E7EB` border).
- Primary CTA button toggles label between "Log in" / "Create account" based on mode.
- Toggle link switches between Login and Signup copy ("New here? Create an account" ⇄ "Already have an account? Log in").
- Submitting navigates to Onboarding.
- "← Back to home" link at the bottom.

### 4. Onboarding (`InvestiGo Onboarding.dc.html`) — 5 steps, single card shell, progress bar + back button in header
1. **Welcome**: illustration placeholder, "Welcome to InvestiGo", intro copy, "Let's Get Started" CTA.
2. **Investment Experience**: single-select cards — Never invested 🌱 / Some knowledge 📘 / Experienced 📈. Selected state = dark filled card with checkmark. Continue disabled until a selection is made.
3. **Goals**: multi-select pill chips — Retirement 🏖️, Savings 💰, Passive Income 🏦, Trading ⚡, ETFs 📊, Crypto ₿, Financial Freedom 🕊️. Continue disabled until ≥1 selected.
4. **Risk Preference**: single-select cards with description subtext — Conservative 🛡️ ("Steady, lower-risk growth"), Balanced ⚖️ ("Mix of growth and stability"), Aggressive 🚀 ("Higher risk, higher potential").
5. **Congratulations**: confetti burst animation (falling colored squares, `@keyframes fall`), badge icon, "You're all set!", green callout card showing "$1,000.00" virtual cash balance, "Start Learning" CTA → Dashboard.

### 5. Dashboard (`InvestiGo Dashboard.dc.html`)
Mobile shell, 440px reference width, `#F5F7FA` background, bottom tab nav (Home/Learn/Portfolio/Games/Profile).
- Header: "Good morning, Alex 👋" + avatar circle.
- 4 stat pills in a row: 🔥 Streak (12), ⚡ XP (860), 🏆 Level (Lv 4), 🪙 Coins (340).
- **Portfolio value card** (dark navy, tappable → Portfolio): value $1,284.60, +28.4% in green, inline SVG sparkline.
- **Continue Learning card** (tappable → Lesson Flow): book icon, lesson title "What is Investing?", progress bar.
- **Daily Challenge card** (tappable → Daily Games): controller icon, "5 market scenarios waiting", "+25 XP · Keep your streak alive".
- **Two-up row**: AI Recommendation card (purple, diversification tip) + Market Mood card (green, "Bullish today").
- **Today's News card**: 2 headline rows with newspaper icon.
- **Recent Achievement card**: gold badge icon + "Beginner Investor unlocked".

### 6. Lesson Path (`InvestiGo Lesson Path.dc.html`)
Duolingo-style vertical lesson map.
- Phase tabs: Beginner / Intermediate 🔒 / Advanced 🔒 / Certification 🔒 — tapping a locked phase shows a banner: "🔒 Complete `<Prev Phase>` to unlock `<Phase>`."
- Each phase lists its lessons as a vertical zig-zag path of circles connected by straight vertical connector lines, alternating left/right offset (~70px) per node:
  - **Completed** lesson: green filled circle (`#22C55E`) with ✓, 64px.
  - **Current** lesson: blue filled circle (`#3B82F6` — tweakable accent), 70px, pulsing ring animation (`@keyframes pulseRing`), "START" badge above the label.
  - **Locked** lesson: gray circle (`#E5E7EB`/`#9CA3AF`) with 🔒, 60px, not tappable.
  - Label below each circle: "`{index}`. `{title}`".
- **Beginner phase lessons (10)**: What is Investing?, Stocks, ETFs, Mutual Funds, Risk vs Return, Compound Interest, Diversification, Market Orders, Bull vs Bear Markets, Reading Stock Charts.
- **Intermediate phase lessons (10)**: Financial Statements, Valuation, P/E Ratio, Market Capitalization, Dividend Investing, Sector Rotation, Economic Indicators, Inflation, Interest Rates, Portfolio Allocation.
- **Advanced phase lessons (10)**: Fundamental Analysis, Technical Analysis, Behavioral Finance, Options Basics, Taxes, Dollar Cost Averaging, Value Investing, Growth Investing, Portfolio Rebalancing, Long-term Wealth Building.
- **Certification phase**: Beginner/Intermediate/Advanced Certification Exams, Final Portfolio Review, Certified Investor Exam.
- Progress model: only the Beginner phase is unlocked initially; lesson 1 is complete, lesson 2 is "current," lessons 3–10 locked. A phase unlocks only once every lesson in the prior phase is completed.
- Tweakable props (see Design Tokens/props section below): `defaultPhase`, `unlockAllPhases`, `showStreak`, `pathAccent`.

### 7. Lesson Flow (`InvestiGo Lesson Flow.dc.html`) — worked example: "What is Investing?"
Single card shell with header (close button, progress bar, streak pill). Stages, in order:
1. **Slide 1 — Concept intro**: eyebrow "Concept · Slide 1 of 4", illustration placeholder, H1, explanatory paragraph, "Continue".
2. **Slide 2 — Real-life analogy**: "seed" analogy, illustration placeholder, a highlighted real-world example callout box.
3. **Slide 3 — Market example**: dark card containing an animated SVG line chart (`stroke-dasharray`/`dashoffset` draw-on animation) illustrating $1,000 → ~$2,594 over 10 years, explanatory paragraph about ~10%/yr average market growth.
4. **Slide 4 — Key takeaways**: checklist of 4 takeaways (green check chips) + a purple "memory tip" callout.
5. **AI Quiz — 3 questions**, conversational one-at-a-time flow:
   - 4 multiple-choice options per question, rendered as full-width rows.
   - On selection, options lock and recolor: correct answer turns green with ✓, the user's wrong pick (if any) turns red with ✕, others gray out.
   - **Correct** → large green feedback card: 🎉 "Correct!", AI explanation of why it's right, a real-world example line, a "fun fact" tip line, "Continue" button (dark navy).
   - **Incorrect** → large red feedback card: ❌ "Incorrect", AI explanation of why the choice was wrong + why the correct one is right, a memory-trick tip line, "Try Again" button (red) that unlocks the question for a retry.
   - After the last question, "Continue" advances to Summary.
6. **Summary**: 📊 icon, "Lesson complete!", score line ("X of Y correct"), the same 4 takeaways repeated as a recap list, "Claim Your Reward" CTA.
7. **Reward**: confetti burst, gold badge icon, "Badge earned! — Beginner Investor", two stat tiles (+XP, +Coins) with a subtle float-in animation, "🔓 Next lesson unlocked" note, "Back to Path" button.

Reuse this exact 4-slide → AI quiz (correct/wrong feedback) → summary → reward structure for every lesson in the curriculum — only the slide content, quiz questions, and takeaways change per lesson.

### 8. Daily Games (`InvestiGo Daily Games.dc.html`)
Same visual language as the quiz, standalone flow (no bottom nav — presented modally), 5 "real market scenario" multiple-choice questions (e.g. Nike earnings beat, inflation-safe assets, Tesla single-day drop, Apple record revenue, rising interest rates). Same select → lock → colored feedback card pattern as the lesson quiz, but feedback is a single explanatory paragraph (no separate example/tip lines) and the button is always labeled "Next Scenario" (green) until the last question, which reads "See Results". Completion screen: 🎮 icon, "Daily challenge complete!", score, +XP/+Coins tiles, and a mini leaderboard (rank, name, XP; "You" row highlighted).

### 9. Virtual Portfolio (`InvestiGo Virtual Portfolio.dc.html`)
Mobile shell with bottom nav (Portfolio tab active).
- Dark portfolio value card: total value, % return, time-range pill selector (1W/1M/3M/1Y/All), SVG line chart, and a 3-column breakdown row (Cash / Invested / Returns).
- **Sector allocation**: conic-gradient donut chart + legend (Technology 45%, ETFs 25%, Healthcare 18%, Consumer 12%).
- **AI Insight callout** (purple): concentration/diversification feedback, e.g. "You invested too heavily into Technology (45%)...".
- **Top Holdings list**: ticker avatar, share count, current value, day % change (green/red).
- **Recent Transactions list**: buy/sell rows with amount deltas.
- **Risk Score card**: label ("Balanced") + horizontal gradient progress bar.

### 10. Market Data (`InvestiGo Market.dc.html`)
Mobile shell with bottom nav.
- Search bar (non-functional placeholder look).
- Dark **Market Mood banner**: mood label + emoji (Bullish/Flat/Bearish depending on tweak), 3 index tickers (S&P 500, Nasdaq, Dow) with % changes colored by mood.
- **Watchlist**: ticker rows with avatar, name, mini SVG sparkline (color = tweakable accent), price, % change.
- **Today's Movers** (toggleable via prop): additional ticker rows for notable movers.
- **Disclaimer callout** (toggleable via prop): "💡 Prices shown reflect live market data. All trades on InvestiGo use virtual money — nothing here is real investment advice or a real transaction."

### 11. Profile (`InvestiGo Profile.dc.html`)
Mobile shell with bottom nav (Profile tab active).
- Identity card (dark navy): avatar initial, name "Alex Rivera", "Level 4 · Balanced Investor", XP progress bar.
- 4-stat row: XP, Streak, Badges, Certificates.
- **Learning Progress** card: per-phase progress bars (Beginner 1/10 active; Intermediate/Advanced shown locked/grayed at 0/10) with a "View full path →" link to Lesson Path.
- **Achievements grid** (4-column): unlocked badges in color (Beginner Investor, 10-Day Streak, First Profit) vs. locked badges at 40% opacity with 🔒 (ETF Explorer, Diversification Master, Quiz Master, First Portfolio, Certified Beginner).
- **Certificates card**: in-progress certificate row ("Beginner Investor — Earned in progress · not yet complete").
- **Goals chips**: user-selected goals from onboarding, shown as colored pills.
- **Weekly Leaderboard**: rank list, "You" row highlighted.
- **Settings card**: Dark Mode toggle and Notifications toggle (working on/off switches, `#22C55E` when on / `#E5E7EB` when off), "Account & Security" row (chevron, non-functional here).
- "Log Out" text link (red `#EF4444`) → back to Landing Page.

## Interactions & Behavior
- **Navigation**: plain anchor links between pages (`<a href="...">`) in the prototype — in production this maps to your router/navigation stack. Flow: Landing → Login → Onboarding (5 steps) → Dashboard ⇄ Lesson Path ⇄ Lesson Flow / Daily Games / Virtual Portfolio / Market / Profile, all cross-linked via a persistent bottom tab bar (Home/Learn/Portfolio/Games/Profile) on the mobile-shell screens.
- **Quiz/game answer flow** (Lesson Flow + Daily Games): tap an option → answer locks → correct option recolors green, wrong pick (if applicable) recolors red, others gray out → feedback card animates in (`popIn` scale+fade, ~0.4s) → explicit Continue/Try-Again/Next action required to proceed (no auto-advance).
- **Progress bar** at the top of Lesson Flow and Daily Games fills proportionally to stage/question index, animated width transition (~0.4–0.5s ease).
- **Confetti**: on Onboarding step 5 and Lesson Flow reward stage, ~24–28 small colored squares are spawned at randomized horizontal positions/delays/durations and fall + rotate out via `@keyframes fall` (CSS transform + opacity, ease-in, 1.4–2.2s).
- **Onboarding step CTAs** are disabled (grayed, non-interactive) until a required selection is made on that step; multi-select (Goals) requires ≥1 chip; single-select steps require exactly one choice.
- **Lesson Path phase lock**: tapping a locked phase tab switches the visible phase but shows a locked banner instead of a path; locked lessons within an unlocked phase are inert (no href/tap target).
- **Landing page**: subtle floating animation on hero's floating stat/badge cards (`@keyframes floatSlow`, infinite loop, no user interaction).
- **Hover states**: buttons generally darken/shade slightly on hover (e.g. dark navy button → slightly lighter navy; light gray buttons → `#E5E7EB`). Use `style-hover` intent from the source as a guide (a `:hover` pseudo-state per button).

## State Management
Minimal local component state per screen — no global store needed to replicate behavior:
- **Login**: `mode` ('login' | 'signup') toggle.
- **Onboarding**: `step` (0–4), `experience` (single value), `goals` (array of ids), `risk` (single value), plus a generated confetti-piece array on reaching step 4.
- **Lesson Flow**: `stageIndex` (0–6 across slides/quiz/summary/reward), `quizIndex` (0–2), `selectedOptionId`, `answerState` ('idle'|'correct'|'wrong'), `correctCount`, confetti array on reward.
- **Daily Games**: `qIndex` (0–4), `selectedId`, `answerState`, `correctCount`.
- **Lesson Path**: `activePhase` (which tab is selected). Progress-per-phase (completed count, current lesson index) should come from real user progress data in production — the prototype hardcodes only Beginner as in-progress (1 of 10 complete, lesson 2 current).
- **Profile**: `darkMode` boolean, `notifications` boolean (both just local UI toggles in the prototype — wire to real settings persistence in production).
- **Data needs for production**: user profile (name, level, XP, coins, streak), per-lesson/per-phase completion state, quiz question bank per lesson (question, 4 options, correct id, correct/wrong explanation text), daily-challenge question bank + leaderboard data, portfolio holdings/transactions/allocation (ideally from a live/simulated market-data feed), watchlist + market indices data, achievements/badges catalog with unlock state, certificates with earned/in-progress status.

## Design Tokens

**Colors**
- Deep Navy (primary/dark surfaces, headings): `#0A2540`
- Investment Green (success, CTAs, positive %): `#22C55E`
- Accent Blue (links, secondary CTAs, "current" state): `#3B82F6`
- Soft White (app background alt): `#FAFAFA`
- Light Gray (app background): `#F5F7FA`
- Border Gray: `#E5E7EB`
- Dark Text: `#1F2937`
- Muted Text: `#6B7280` / secondary muted `#9CA3AF`
- Gold (gamification): `#F4B400`
- Success (alt green, used in some progress fills): `#34D399`
- Warning: `#F59E0B`
- Error / negative %: `#EF4444`
- Purple Achievement (AI callouts, purple badges): `#8B5CF6`
- Supporting tints used in cards: `#EFF6FF` (blue tint), `#F0FDF4` (green tint), `#FEF3C7`/`#FEF9E7` (gold/amber tint), `#F3E8FF` (purple tint), `#FEF2F2` (red tint)

**Typography**
- Font family: Inter (400/500/600/700/800 weights loaded via Google Fonts). Headings should map to SF Pro Display / Inter Bold per brand spec — Inter was used throughout the prototype for both headings and body.
- Scale used: hero H1 ~42–52px/800, screen H1 ~24–32px/800, section headers ~20–24px/800, card titles ~14–17px/700, body ~14–17px/400–600, small/meta ~10–13px/600–700.

**Spacing / Radius / Shadow**
- Card radius: 14–24px depending on card size (small chips/pills use 999px full-round).
- Standard card shadow: `0 2px 8–10px rgba(10,37,64,0.05)` on light cards; deeper `0 10–20px 24–60px rgba(10,37,64,0.14–0.35)` on elevated dark/hero cards.
- Buttons: large tap targets, 14–18px vertical padding, 12–16px radius.
- Mobile screen shell: 440px reference width, 16–24px outer padding, 12–24px gaps between stacked cards.

## Props / Tweakables (already wired in the prototype — replicate as config/feature flags if useful)
- **Lesson Path**: `defaultPhase` (enum: beginner/intermediate/advanced/certification), `unlockAllPhases` (bool, dev/preview override), `showStreak` (bool), `pathAccent` (color, default `#3B82F6`).
- **Market**: `moodTone` (enum: bullish/neutral/bearish — drives mood label/emoji/color and index % signs), `showMovers` (bool), `showDisclaimer` (bool), `accentColor` (color, default `#22C55E`, used for sparkline strokes).

## Assets
No external image/illustration assets were used — all "illustrations" are dashed-border placeholder boxes labeled with what should go there (e.g. "illustration: seed growing into plant"), and all iconography is emoji standing in for a real icon/illustration set. Source real financial-education illustrations (flat style, young professionals, charts, coins, growth, mobile usage, celebration) and a proper icon library before shipping.

## Files
All files below are included in this handoff folder:
- `InvestiGo Landing Page.dc.html` — marketing site
- `InvestiGo About.dc.html` — About/mission page
- `InvestiGo Login.dc.html` — Login/Signup
- `InvestiGo Onboarding.dc.html` — 5-screen onboarding
- `InvestiGo Dashboard.dc.html` — home dashboard
- `InvestiGo Lesson Path.dc.html` — lesson map (Beginner/Intermediate/Advanced/Certification)
- `InvestiGo Lesson Flow.dc.html` — full lesson experience (slides → AI quiz → summary → reward)
- `InvestiGo Daily Games.dc.html` — daily challenge (5 market scenarios)
- `InvestiGo Virtual Portfolio.dc.html` — portfolio screen
- `InvestiGo Market.dc.html` — live market data / watchlist
- `InvestiGo Profile.dc.html` — profile, achievements, settings
- `support.js` — runtime helper required by the `.dc.html` files to render in a browser (not needed once recreated in your target framework)

Open any `.dc.html` file directly in a browser to view it live.
