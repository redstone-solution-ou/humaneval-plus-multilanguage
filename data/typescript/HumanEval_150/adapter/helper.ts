function check(c: number, n: number, x: number, y: number, expected: number): void {
  const result = solution.xOrY(n, x, y);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
