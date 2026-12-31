function check(c: number, s: string, n: number, expected: number): void {
  const result = solution.fruitDistribution(s, n);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
