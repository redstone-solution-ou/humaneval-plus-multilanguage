function check(c: number, s: string, expected: boolean): void {
  const result: unknown = solution.isHappy(s);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
