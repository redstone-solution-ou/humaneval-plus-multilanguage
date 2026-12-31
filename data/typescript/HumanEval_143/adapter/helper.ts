function check(c: number, sentence: string, expected: string): void {
  const result: unknown = solution.wordsInSentence(sentence);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
