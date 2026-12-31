function check(c, sentence, expected) {
  const result = solution.wordsInSentence(sentence);
  if (result !== expected) {
    const shown = typeof result === "string" ? JSON.stringify(result) : String(result);
    throw new Error(`case ${c}: got ${shown}, expected ${JSON.stringify(expected)}`);
  }
}
