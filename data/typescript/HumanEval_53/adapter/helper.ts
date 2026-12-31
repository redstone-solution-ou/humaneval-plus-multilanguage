function check(c: number, x: bigint, y: bigint, expected: bigint): void {
  const result = solution.add(x, y);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
