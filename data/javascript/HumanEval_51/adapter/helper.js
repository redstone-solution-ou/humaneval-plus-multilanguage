function check(c, text, expected) {
  const result = solution.removeVowels(text);
  if (result !== expected) {
    const shown = typeof result === "string" ? JSON.stringify(result) : String(result);
    throw new Error(`case ${c}: got ${shown}, expected ${JSON.stringify(expected)}`);
  }
}
