function check(c, string, expected) {
  const result = solution.strlen(string);
  if (result !== expected) {
    const shown = typeof result === "bigint" ? `${result}n` : typeof result === "string" ? JSON.stringify(result) : String(result);
    throw new Error(`case ${c}: got ${shown}, expected ${expected}`);
  }
}
