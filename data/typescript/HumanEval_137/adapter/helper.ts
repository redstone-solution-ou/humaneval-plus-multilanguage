function check(c: number, a: number | string, b: number | string, expected: number | string | null): void {
  const result: unknown = solution.compareOne(a, b);
  const ok =
    result === expected ||
    (typeof result === "number" &&
      typeof expected === "number" &&
      Number.isFinite(expected) &&
      Math.abs(result - expected) <= 1e-6 + 1e-7 * Math.abs(expected));
  if (!ok) {
    const show = (v: unknown): string => (typeof v === "string" ? JSON.stringify(v) : String(v));
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
