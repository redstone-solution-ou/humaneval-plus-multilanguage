function check(c: number, text: string, substring: string, expected: number): void {
  const result = solution.howManyTimes(text, substring);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${expected}`);
  }
}
