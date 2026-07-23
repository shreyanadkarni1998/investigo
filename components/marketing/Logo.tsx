export function Logo({ size = 34, radius = 10 }: { size?: number; radius?: number }) {
  return (
    <div
      className="flex items-center justify-center bg-gradient-to-br from-green to-blue font-extrabold text-white"
      style={{
        width: size,
        height: size,
        borderRadius: radius,
        fontSize: Math.round(size * 0.42),
      }}
    >
      I
    </div>
  );
}
