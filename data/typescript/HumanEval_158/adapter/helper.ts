function check(c: number, words: string[], expected: string): void {
  const result = solution.findMax(words);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
