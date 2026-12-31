function check(c, s, expected) {
  const result = solution.countUpper(s);
  if (result !== expected) {
    const shown = typeof result === "string" ? JSON.stringify(result) : String(result);
    throw new Error(`case ${c}: got ${shown}, expected ${expected}`);
  }
}
