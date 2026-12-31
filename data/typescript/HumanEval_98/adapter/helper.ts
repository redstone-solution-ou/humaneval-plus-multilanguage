function check(c: number, s: string, expected: number): void {
  const result = solution.countUpper(s);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${result}, expected ${expected}`);
  }
}
