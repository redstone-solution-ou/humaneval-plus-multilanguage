function check(c, string, substring, expected) {
  const result = solution.howManyTimes(string, substring);
  if (result !== expected) {
    const shown = typeof result === "string" ? JSON.stringify(result) : String(result);
    throw new Error(`case ${c}: got ${shown}, expected ${expected}`);
  }
}
