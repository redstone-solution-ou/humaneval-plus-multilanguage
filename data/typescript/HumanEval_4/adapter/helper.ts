function check(c: number, numbers: number[], expected: number): void {
  const result: unknown = solution.meanAbsoluteDeviation(numbers);
  const ok =
    typeof result === "number" &&
    (Object.is(result, expected) ||
      result === expected ||
      Math.abs(result - expected) <= 1e-6 + 1e-7 * Math.abs(expected) && Number.isFinite(result));
  if (!ok) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
