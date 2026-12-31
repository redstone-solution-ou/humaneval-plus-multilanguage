function check(c: number, value: number, expected: number): void {
  const result: number = solution.truncateNumber(value);
  const ok =
    typeof result === "number" &&
    (Object.is(result, expected) ||
      result === expected ||
      Math.abs(result - expected) <= 1e-6 + 1e-7 * Math.abs(expected));
  if (!ok) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
