function check(c: number, s: string, expected: number): void {
  const result = solution.vowelsCount(s);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
