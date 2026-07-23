const COLORS = ["#22C55E", "#3B82F6", "#F4B400", "#8B5CF6", "#EF4444"];

interface ConfettiPiece {
  left: number;
  delay: number;
  duration: number;
  size: number;
  color: string;
}

// Deterministic pseudo-random spread computed once at module load (not
// during render, so it never trips the react-hooks/purity rule — Math.random
// during render/useMemo/effects is flagged under React 19's stricter rules).
// Same layout every mount, which is fine for a decorative confetti burst.
function buildPieces(count: number): ConfettiPiece[] {
  return Array.from({ length: count }, (_, i) => {
    const frac = (n: number) => (Math.abs(Math.sin(n)) * 10000) % 1;
    return {
      left: Math.round(frac(i * 12.9898) * 100),
      delay: Math.round(frac(i * 78.233) * 600) / 1000,
      duration: Math.round((1.4 + frac(i * 45.164) * 0.8) * 100) / 100,
      size: 6 + Math.round(frac(i * 94.673) * 6),
      color: COLORS[i % COLORS.length],
    };
  });
}

const DEFAULT_PIECES = buildPieces(26);

export function ConfettiBurst({ count = 26 }: { count?: number }) {
  const pieces = count === 26 ? DEFAULT_PIECES : buildPieces(count);

  return (
    <div aria-hidden className="pointer-events-none absolute inset-0 overflow-hidden">
      {pieces.map((p, i) => (
        <div
          key={i}
          className="absolute -top-2.5 rounded-sm animate-fall"
          style={{
            left: `${p.left}%`,
            width: p.size,
            height: p.size,
            backgroundColor: p.color,
            animationDelay: `${p.delay}s`,
            animationDuration: `${p.duration}s`,
          }}
        />
      ))}
    </div>
  );
}
