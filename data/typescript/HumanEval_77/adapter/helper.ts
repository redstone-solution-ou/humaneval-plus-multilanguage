function check(c: number, a: bigint, expected: boolean): void {
  const result = solution.isCube(a);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
