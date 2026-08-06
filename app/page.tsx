import Link from "next/link";
import { Logo } from "@/components/marketing/Logo";
import { MarketHeroVisual } from "@/components/marketing/MarketHeroVisual";
import { ConceptVisual } from "@/components/shared/ConceptVisual";
import { InvestingIcon, type IconName } from "@/components/icons/InvestingIcons";
import type { IconTone } from "@/lib/data/lessonIcons";

export const metadata = { title: "InvestiGo: Learn Investing Without Risk" };

export default function LandingPage() {
  return (
    <div className="w-full overflow-x-hidden bg-soft">
      {/* NAV */}
      <div className="sticky top-0 z-50 border-b border-border bg-soft/85 backdrop-blur-md">
        <div className="mx-auto flex max-w-[1200px] items-center justify-between px-6 py-[18px] sm:px-8">
          <div className="flex items-center gap-2.5">
            <Logo size={34} radius={10} />
            <span className="text-[19px] font-extrabold tracking-[-0.01em] text-navy">InvestiGo</span>
          </div>
          <div className="hidden items-center gap-9 md:flex">
            <a href="#features" className="text-[15px] font-medium text-[#374151] hover:text-navy">
              Features
            </a>
            <Link href="/about" className="text-[15px] font-medium text-[#374151] hover:text-navy">
              How it works
            </Link>
            <a href="#faq" className="text-[15px] font-medium text-[#374151] hover:text-navy">
              FAQ
            </a>
            <Link href="/learn" className="text-[15px] font-bold text-navy hover:text-navy-light">
              Start Learning
            </Link>
            <Link href="/market" className="text-[15px] font-bold text-navy hover:text-navy-light">
              Market
            </Link>
          </div>
          <div className="flex items-center gap-2 sm:gap-3.5">
            <Link
              href="/learn"
              className="whitespace-nowrap rounded-xl bg-navy px-3 py-2 text-[12px] font-bold text-white hover:bg-navy-light sm:px-5 sm:py-[11px] sm:text-[14px]"
            >
              Start Learning Free
            </Link>
          </div>
        </div>
      </div>

      {/* HERO */}
      <div className="mx-auto grid max-w-[1200px] grid-cols-1 items-center gap-[60px] px-6 py-[88px] pb-[100px] sm:px-8 lg:grid-cols-2">
        <div>
          <div className="mb-[22px] inline-flex items-center gap-2 rounded-full bg-tint-green px-3.5 py-[7px] text-[13px] font-bold text-[#166534]">
            <span>🎓</span>
            <span>AI-powered · 100% free</span>
          </div>
          <h1 className="mb-[22px] text-[42px] font-black leading-[1.05] tracking-[-0.02em] text-navy sm:text-[56px]">
            Learn Investing
            <br />
            Without Risk.
          </h1>
          <p className="mb-[34px] max-w-[460px] text-[19px] leading-[1.6] text-muted">
            30 free chapters from beginner to advanced, real-world examples, and an AI quiz after every lesson.
            There is no account and no sign-up, so you can just start learning.
          </p>
          <div className="flex flex-wrap gap-3.5">
            <Link
              href="/learn"
              className="rounded-2xl bg-green px-7 py-4 text-[16px] font-bold text-white shadow-[0_10px_24px_rgba(34,197,94,0.28)] hover:bg-green-dark"
            >
              Start Learning Free
            </Link>
            <Link
              href="/market"
              className="flex items-center gap-2 rounded-2xl border border-border bg-white px-7 py-4 text-[16px] font-bold text-navy hover:bg-bg"
            >
              📈 Explore the Market
            </Link>
          </div>
          <div className="mt-10 flex gap-7">
            <Stat value="30" label="Free chapters" />
            <Stat value="3" label="Levels" />
            <Stat value="$0" label="Cost, ever" />
          </div>
        </div>

        <MarketHeroVisual />
      </div>

      {/* TRUST STRIP */}
      <div className="border-y border-border bg-white">
        <div className="mx-auto flex max-w-[1200px] flex-wrap justify-between gap-5 px-6 py-7 sm:px-8">
          <TrustItem emoji="📚" label="30 Free Chapters" />
          <TrustItem emoji="🤖" label="AI Tutor" />
          <TrustItem emoji="🧠" label="Quiz Every Chapter" />
          <TrustItem emoji="📈" label="Market Insights" />
          <TrustItem emoji="🚫" label="No Sign-Up" />
        </div>
      </div>

      {/* PROBLEM */}
      <div className="mx-auto max-w-[1000px] px-6 py-[110px] pb-[70px] text-center sm:px-8">
        <h2 className="mb-4 text-[32px] font-extrabold tracking-[-0.01em] text-navy sm:text-[38px]">
          Why most people never start investing
        </h2>
        <p className="mb-14 text-[17px] text-muted">It&apos;s not a lack of money. It&apos;s a lack of confidence.</p>
        <div className="grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-4">
          <ProblemCard
            icon="shield"
            tone="red"
            title="Fear of losing money"
            body="One wrong move feels catastrophic when it's real cash."
          />
          <ProblemCard
            icon="newspaper"
            tone="purple"
            title="Information overload"
            body="Endless articles and hot takes, no clear starting point."
          />
          <ProblemCard
            icon="document"
            tone="gold"
            title="Financial jargon"
            body="P/E ratios and dividend yields shouldn't require a dictionary."
          />
          <ProblemCard
            icon="target"
            tone="blue"
            title="No practical experience"
            body="Books explain investing. They don't let you practice it."
          />
        </div>
      </div>

      {/* SOLUTION / FEATURES */}
      <div id="features" className="bg-navy px-6 py-[110px] sm:px-8">
        <div className="mx-auto max-w-[1200px]">
          <div className="mb-15 text-center">
            <h2 className="mb-4 text-[32px] font-extrabold tracking-[-0.01em] text-white sm:text-[38px]">
              How we solve it
            </h2>
            <p className="text-[17px] text-[#94A3B8]">Everything you need to go from curious to confident.</p>
          </div>
          <div className="grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-3">
            <FeatureCard icon="lightbulb" title="AI Teacher" body="Explains any concept, adapts to how you learn." />
            <FeatureCard icon="basket" title="30 Free Chapters" body="Beginner, Intermediate, and Advanced, with 10 chapters each." />
            <FeatureCard icon="target" title="AI Quiz Every Chapter" body="10 questions per lesson with instant feedback." />
            <FeatureCard icon="magnifier" title="Real-World Examples" body="Every concept paired with a simple, concrete example." />
            <FeatureCard icon="candlestick" title="Market Insight" body="Lessons connect concepts to real market behavior." />
            <FeatureCard icon="shield" title="No Sign-Up Required" body="Click a chapter and start. No account, ever." />
          </div>
        </div>
      </div>

      {/* JOURNEY TIMELINE */}
      <div id="journey" className="mx-auto max-w-[1000px] px-6 py-[110px] sm:px-8">
        <div className="mb-16 text-center">
          <h2 className="mb-4 text-[32px] font-extrabold tracking-[-0.01em] text-navy sm:text-[38px]">
            Your learning journey
          </h2>
          <p className="text-[17px] text-muted">Structured like a game. Paced like real learning.</p>
        </div>
        <div className="relative flex items-start justify-between">
          <div className="absolute left-[56px] right-[56px] top-7 hidden h-[3px] bg-border sm:block" />
          <JourneyStep bg="#22C55E" shadow="rgba(34,197,94,0.3)" label="🌱" title="Beginner" />
          <JourneyStep bg="#3B82F6" shadow="rgba(59,130,246,0.3)" label="📈" title="Intermediate" />
          <JourneyStep bg="#8B5CF6" shadow="rgba(139,92,246,0.3)" label="🚀" title="Advanced" />
        </div>
      </div>

      {/* VISUAL CONCEPT GALLERY */}
      <div className="bg-bg px-6 py-[100px] sm:px-8">
        <div className="mx-auto max-w-[1100px] text-center">
          <h2 className="mb-4 text-[28px] font-extrabold tracking-[-0.01em] text-navy sm:text-[34px]">
            Every concept, explained visually
          </h2>
          <p className="mb-12 text-[17px] text-muted">
            No dense paragraphs. Each idea gets a simple diagram and a plain-English explanation.
          </p>
          <div className="grid grid-cols-2 gap-5 sm:grid-cols-3 lg:grid-cols-6">
            <GalleryIcon icon="growth" tone="green" label="Growth" />
            <GalleryIcon icon="pie" tone="purple" label="Diversification" />
            <GalleryIcon icon="scale" tone="red" label="Risk & Return" />
            <GalleryIcon icon="coins" tone="gold" label="Compounding" />
            <GalleryIcon icon="basket" tone="blue" label="ETFs & Funds" />
            <GalleryIcon icon="candlestick" tone="green" label="Reading Charts" />
          </div>
        </div>
      </div>

      {/* TESTIMONIALS */}
      <div className="bg-bg px-6 py-[100px] sm:px-8">
        <div className="mx-auto max-w-[1100px]">
          <h2 className="mb-12 text-center text-[28px] font-extrabold tracking-[-0.01em] text-navy sm:text-[34px]">
            Loved by first-time investors
          </h2>
          <div className="grid grid-cols-1 gap-[22px] sm:grid-cols-2 lg:grid-cols-3">
            <Testimonial
              quote="I finally understand what an ETF actually is, and I practiced buying one without risking a cent."
              name="Maya R."
              meta="First-time investor"
            />
            <Testimonial
              quote="The streaks got me hooked the way Duolingo did. Except now I actually know how to diversify."
              name="Devon K."
              meta="28, engineer"
            />
            <Testimonial
              quote="I was terrified of the stock market. Now I have a real strategy, and it didn't cost me anything to learn it."
              name="Priya S."
              meta="Grad student"
            />
          </div>
        </div>
      </div>

      {/* MISSION / FREE FOR EVERYONE */}
      <div id="mission" className="mx-auto max-w-[900px] px-6 py-[110px] text-center sm:px-8">
        <div className="mb-[22px] inline-flex items-center gap-2 rounded-full bg-tint-green px-3.5 py-[7px] text-[13px] font-bold text-[#166534]">
          <span>💚</span>
          <span>Free for everyone</span>
        </div>
        <h2 className="mb-[18px] text-[32px] font-extrabold tracking-[-0.01em] text-navy sm:text-[38px]">
          InvestiGo is 100% free.
        </h2>
        <p className="mx-auto max-w-[620px] text-[17px] leading-[1.65] text-muted">
          We&apos;re building an economy where everyone learns to invest without fear, not one where financial
          education is a luxury. Every lesson, quiz, and AI explanation is free, with no account required, for as
          long as InvestiGo exists.
        </p>
      </div>

      {/* FAQ */}
      <div id="faq" className="bg-bg px-6 py-[100px] sm:px-8">
        <div className="mx-auto max-w-[760px]">
          <h2 className="mb-10 text-center text-[28px] font-extrabold tracking-[-0.01em] text-navy sm:text-[34px]">
            Frequently asked questions
          </h2>
          <div className="flex flex-col gap-3.5">
            <FaqItem
              q="Is this real money?"
              a="No. InvestiGo is a free education platform. Lessons include a market-insight section grounded in real market behavior, but no real money is ever involved."
            />
            <FaqItem
              q="Do I need any experience?"
              a={'None at all. Lessons start from "what is investing?" and build up gradually, just like a language app.'}
            />
            <FaqItem
              q="Do I need to sign up or create an account?"
              a="No. There are no accounts on InvestiGo. Click Start Learning, pick a level, and jump straight into any chapter."
            />
            <FaqItem
              q="How long does each chapter take?"
              a="About 10 to 15 minutes: four concepts with real-world examples, a market insight, key takeaways, common mistakes, and a 10-question AI quiz."
            />
          </div>
        </div>
      </div>

      {/* FINAL CTA */}
      <div className="mx-auto max-w-[900px] px-6 py-[100px] text-center sm:px-8">
        <h2 className="mb-4 text-[28px] font-extrabold tracking-[-0.01em] text-navy sm:text-[36px]">
          Ready to invest in yourself?
        </h2>
        <p className="mb-[30px] text-[17px] text-muted">No account needed. Pick a level and start reading.</p>
        <Link
          href="/learn"
          className="inline-block rounded-2xl bg-green px-8 py-[18px] text-[17px] font-bold text-white shadow-[0_10px_24px_rgba(34,197,94,0.28)] hover:bg-green-dark"
        >
          Start Learning Free
        </Link>
      </div>

      {/* FOOTER */}
      <div className="bg-navy px-6 py-15 pb-9 sm:px-8">
        <div className="mx-auto max-w-[1200px]">
          <div className="mb-11 grid grid-cols-1 gap-10 sm:grid-cols-[2fr_1fr_1fr]">
            <div>
              <div className="mb-3.5 flex items-center gap-2.5">
                <Logo size={30} radius={9} />
                <span className="text-[17px] font-extrabold text-white">InvestiGo</span>
              </div>
              <p className="max-w-[280px] text-[13px] leading-[1.6] text-[#94A3B8]">
                Learn investing by practicing, not by risking real money. An education platform, not a brokerage.
              </p>
            </div>
            <div>
              <div className="mb-3.5 text-[13px] font-bold text-white">Product</div>
              <div className="flex flex-col gap-2.5">
                <a href="#features" className="text-[13px] text-[#94A3B8] hover:text-white">
                  Features
                </a>
                <Link href="/learn" className="text-[13px] text-[#94A3B8] hover:text-white">
                  Start Learning
                </Link>
              </div>
            </div>
            <div>
              <div className="mb-3.5 text-[13px] font-bold text-white">Company</div>
              <div className="flex flex-col gap-2.5">
                <Link href="/about" className="text-[13px] text-[#94A3B8] hover:text-white">
                  About
                </Link>
                <a
                  href="https://medium.com/@shreya.nadkarni1998/the-product-journey-behind-building-investigo-f2e03d5049b6"
                  target="_blank"
                  rel="noopener noreferrer"
                  className="text-[13px] text-[#94A3B8] hover:text-white"
                >
                  Blog
                </a>
              </div>
            </div>
          </div>
          <div className="flex flex-wrap justify-between gap-3 border-t border-[#1E3A5C] pt-6">
            <div className="text-[12px] text-[#64748B]">
              © 2026 InvestiGo. Not a broker-dealer. Educational simulation only.
            </div>
          </div>
          <div className="mt-2 w-full text-left text-[12px] text-[#64748B]">Created by Shreya Girish Nadkarni</div>
        </div>
      </div>
    </div>
  );
}

function Stat({ value, label }: { value: string; label: string }) {
  return (
    <div>
      <div className="text-[22px] font-extrabold text-navy">{value}</div>
      <div className="text-[13px] text-muted">{label}</div>
    </div>
  );
}

function TrustItem({ emoji, label }: { emoji: string; label: string }) {
  return (
    <div className="flex items-center gap-2 text-[14px] font-semibold text-muted">
      <span>{emoji}</span>
      <span>{label}</span>
    </div>
  );
}

function ProblemCard({
  icon,
  tone,
  title,
  body,
}: {
  icon: IconName;
  tone: IconTone;
  title: string;
  body: string;
}) {
  return (
    <div className="rounded-[20px] border border-border bg-white p-6 px-5 text-left">
      <ConceptVisual icon={icon} tone={tone} size="sm" className="mb-3.5" />
      <div className="mb-1.5 text-[15px] font-bold text-navy">{title}</div>
      <div className="text-[13px] leading-[1.5] text-muted">{body}</div>
    </div>
  );
}

function FeatureCard({ icon, title, body }: { icon: IconName; title: string; body: string }) {
  return (
    <div className="rounded-[20px] bg-navy-700 p-7 px-[22px]">
      <div className="mb-4 flex h-11 w-11 items-center justify-center rounded-xl bg-white/10 text-white">
        <InvestingIcon name={icon} className="h-6 w-6" />
      </div>
      <div className="mb-2 text-[16px] font-bold text-white">{title}</div>
      <div className="text-[13px] leading-[1.5] text-[#94A3B8]">{body}</div>
    </div>
  );
}

function GalleryIcon({ icon, tone, label }: { icon: IconName; tone: IconTone; label: string }) {
  return (
    <div className="flex flex-col items-center gap-3">
      <ConceptVisual icon={icon} tone={tone} size="md" />
      <div className="text-[13px] font-bold text-navy">{label}</div>
    </div>
  );
}

function JourneyStep({ bg, shadow, label, title }: { bg: string; shadow: string; label: string; title: string }) {
  return (
    <div className="relative z-10 flex flex-1 flex-col items-center gap-3.5">
      <div
        className="flex h-14 w-14 items-center justify-center rounded-full text-[22px] font-extrabold text-white"
        style={{ background: bg, boxShadow: `0 8px 18px ${shadow}` }}
      >
        {label}
      </div>
      <div className="text-[14px] font-bold text-navy">{title}</div>
    </div>
  );
}

function Testimonial({ quote, name, meta }: { quote: string; name: string; meta: string }) {
  return (
    <div className="rounded-[20px] bg-white p-6 shadow-card-md">
      <div className="mb-3 text-gold">★★★★★</div>
      <p className="mb-4 text-[15px] leading-[1.6] text-ink">&ldquo;{quote}&rdquo;</p>
      <div className="text-[13px] font-bold text-navy">{name}</div>
      <div className="text-[12px] text-muted">{meta}</div>
    </div>
  );
}

function FaqItem({ q, a }: { q: string; a: string }) {
  return (
    <div className="rounded-2xl bg-white px-6 py-5">
      <div className="mb-2 text-[15px] font-bold text-navy">{q}</div>
      <div className="text-[14px] leading-[1.6] text-muted">{a}</div>
    </div>
  );
}
