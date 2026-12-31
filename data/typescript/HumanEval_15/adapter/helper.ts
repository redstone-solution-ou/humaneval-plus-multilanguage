function check(c: number, n: number, expected: string): void {
  const result = solution.stringSequence(n);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`);
  }
}
