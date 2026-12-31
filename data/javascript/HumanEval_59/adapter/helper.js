function check(c, n, expected) {
  const result = solution.largestPrimeFactor(n);
  if (result !== expected) {
    const shown = typeof result === "bigint" ? `${result}n` : typeof result === "string" ? JSON.stringify(result) : String(result);
    throw new Error(`case ${c}: got ${shown}, expected ${expected}`);
  }
}
