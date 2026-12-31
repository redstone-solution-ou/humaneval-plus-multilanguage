function check(c: number, l1: number[], l2: number[], expected: number[]): void {
  const actual = solution.common(l1, l2);
  const close = (a: number, e: number): boolean =>
    Object.is(a, e) ||
    (Number.isFinite(e) && Math.abs(a - e) <= 1e-6 + 1e-7 * Math.abs(e));
  const ok =
    Array.isArray(actual) &&
    actual.length === expected.length &&
    expected.every((e, i) => {
      const a: unknown = actual[i];
      return typeof a === "number" && close(a, e);
    });
  if (!ok) {
    const show = (v: unknown): string =>
      Array.isArray(v) ? `[${v.map(String).join(", ")}]` : String(v);
    throw new Error(`case ${c}: got ${show(actual)}, expected ${show(expected)}`);
  }
}
