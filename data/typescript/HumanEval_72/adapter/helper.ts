function check(c: number, q: number[], w: number, expected: boolean): void {
  const result = solution.willItFly(q, w);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
