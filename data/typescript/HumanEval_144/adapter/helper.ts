function check(c: number, x: string, n: string, expected: boolean): void {
  const result = solution.simplify(x, n);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
