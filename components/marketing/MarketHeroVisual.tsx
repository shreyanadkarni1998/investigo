const TICKERS = [
  { symbol: "VOO", name: "Vanguard S&P 500", price: "$542.18", change: "+0.8%", up: true },
  { symbol: "AAPL", name: "Apple", price: "$228.40", change: "+1.2%", up: true },
  { symbol: "QQQ", name: "Invesco QQQ", price: "$486.90", change: "+0.5%", up: true },
  { symbol: "TSLA", name: "Tesla", price: "$248.50", change: "-0.6%", up: false },
];

export function MarketHeroVisual() {
  return (
    <div className="relative hidden h-[480px] lg:block">
      <div className="absolute left-1/2 top-0 h-[460px] w-[340px] -translate-x-1/2 rounded-[28px] bg-navy p-5 shadow-[0_30px_60px_rgba(10,37,64,0.25)]">
        <div className="mb-1 text-[11px] font-bold uppercase tracking-[.04em] text-[#94A3B8]">Markets · Practice</div>
        <div className="mb-4 flex items-end justify-between">
          <div className="text-[26px] font-extrabold text-white">$10,482.30</div>
          <div className="text-[13px] font-bold text-green-alt">▲ +4.8%</div>
        </div>

        <svg viewBox="0 0 300 90" className="mb-5 h-[90px] w-full">
          <polyline
            points="0,70 30,65 60,68 90,50 120,55 150,35 180,40 210,20 240,28 270,10 300,15"
            fill="none"
            stroke="#34D399"
            strokeWidth="3"
            strokeLinecap="round"
            strokeLinejoin="round"
          />
        </svg>

        <div className="flex flex-col gap-2">
          {TICKERS.map((t) => (
            <div key={t.symbol} className="flex items-center justify-between rounded-xl bg-white/5 px-3.5 py-2.5">
              <div>
                <div className="text-[13px] font-bold text-white">{t.symbol}</div>
                <div className="text-[10.5px] text-[#94A3B8]">{t.name}</div>
              </div>
              <div className="text-right">
                <div className="text-[13px] font-bold text-white">{t.price}</div>
                <div className={`text-[11px] font-bold ${t.up ? "text-green-alt" : "text-[#F87171]"}`}>
                  {t.change}
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>

      <div className="absolute -left-[30px] -top-[42px] z-[2] flex animate-float-slow items-center gap-2.5 rounded-2xl bg-white px-4 py-3 shadow-[0_12px_28px_rgba(10,37,64,0.14)]">
        <span className="text-[20px]">🏦</span>
        <div>
          <div className="text-[12px] font-bold text-navy">Real brands</div>
          <div className="text-[11px] text-muted">VOO · AAPL · QQQ</div>
        </div>
      </div>

      <div
        className="absolute -right-3.5 bottom-20 flex items-center gap-2.5 rounded-2xl bg-white px-4 py-3 shadow-[0_12px_28px_rgba(10,37,64,0.14)]"
        style={{ animation: "floatSlow 4.5s ease-in-out infinite 0.5s" }}
      >
        <span className="text-[20px]">🎮</span>
        <div>
          <div className="text-[12px] font-bold text-navy">Practice investing</div>
          <div className="text-[11px] text-muted">Beginner → Advanced</div>
        </div>
      </div>
    </div>
  );
}
