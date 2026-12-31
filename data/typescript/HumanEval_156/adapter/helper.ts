function check(c: number, num: number, expected: string): void {
  const result = solution.intToMiniRoman(num);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
