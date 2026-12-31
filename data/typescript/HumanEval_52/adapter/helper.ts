function check(c: number, numbers: readonly number[], threshold: number, expected: boolean): void {
  const result = solution.belowThreshold(numbers, threshold);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
