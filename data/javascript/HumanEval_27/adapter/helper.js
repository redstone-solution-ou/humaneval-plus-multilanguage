function check(c, string, expected) {
  const result = solution.flipCase(string);
  if (result !== expected) {
    const shown = typeof result === "string" ? JSON.stringify(result) : String(result);
    throw new Error(`case ${c}: got ${shown}, expected ${JSON.stringify(expected)}`);
  }
}
