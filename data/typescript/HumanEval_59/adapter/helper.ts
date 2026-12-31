function check(c: number, n: number, expected: number): void {
  const result = solution.largestPrimeFactor(n);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
