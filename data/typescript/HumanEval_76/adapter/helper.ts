function check(c: number, x: bigint, n: bigint, expected: boolean): void {
  const result = solution.isSimplePower(x, n);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
