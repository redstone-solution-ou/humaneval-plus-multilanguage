function check(c, word, expected) {
  const result = solution.getClosestVowel(word);
  if (result !== expected) {
    let shown;
    try {
      shown = typeof result === "string" ? JSON.stringify(result) : String(result);
    } catch {
      shown = typeof result;
    }
    throw new Error(`case ${c}: got ${shown}, expected ${JSON.stringify(expected)}`);
  }
}
