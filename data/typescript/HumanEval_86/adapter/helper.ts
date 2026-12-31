function check(c: number, s: string, expected: string): void {
  const result = solution.antiShuffle(s);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
