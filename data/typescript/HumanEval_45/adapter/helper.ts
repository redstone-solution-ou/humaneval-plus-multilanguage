function check(c: number, a: number, h: number, expected: number): void {
  const result: number = solution.triangleArea(a, h);
  if (Object.is(result, expected) || result === expected) {
    return;
  }
  const close =
    typeof result === "number" &&
    Number.isFinite(result) &&
    Number.isFinite(expected) &&
    Math.abs(result - expected) <= 1e-6 + 1e-7 * Math.abs(expected);
  if (!close) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
