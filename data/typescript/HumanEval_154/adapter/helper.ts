function check(c: number, a: string, b: string, expected: boolean): void {
  const result = solution.cycpatternCheck(a, b);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`);
  }
}
