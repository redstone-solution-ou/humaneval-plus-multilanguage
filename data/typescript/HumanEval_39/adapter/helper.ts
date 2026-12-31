function check(c: number, n: number, expected: bigint): void {
  const result = solution.primeFib(n);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
