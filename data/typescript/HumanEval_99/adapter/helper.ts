function check(c: number, value: string, expected: bigint): void {
  const result = solution.closestInteger(value);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
