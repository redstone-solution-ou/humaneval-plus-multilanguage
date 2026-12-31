function check(c, game, guess, expected) {
  const result = solution.compare(game, guess);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!ok) {
    const shown = Array.isArray(result) ? `[${result.map(String).join(", ")}]` : String(result);
    throw new Error(`case ${c}: got ${shown}, expected [${expected.join(", ")}]`);
  }
}
