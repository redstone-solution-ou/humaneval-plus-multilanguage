function check(c: number, s0: string, s1: string, expected: boolean): void {
  const result = solution.sameChars(s0, s1);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`);
  }
}
