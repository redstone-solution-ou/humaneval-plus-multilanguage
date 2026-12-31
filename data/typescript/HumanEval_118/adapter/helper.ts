function check(c: number, word: string, expected: string): void {
  const result = solution.getClosestVowel(word);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
