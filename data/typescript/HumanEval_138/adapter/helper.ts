function check(c: number, n: number, expected: boolean): void {
  const actual = solution.isEqualToSumEven(n);
  if (actual !== expected) {
    throw new Error(`case ${c}: got ${String(actual)}, expected ${String(expected)}`);
  }
}
