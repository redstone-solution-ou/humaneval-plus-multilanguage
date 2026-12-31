function check(c, n, expected) {
  const result = solution.sumToN(n);
  if (result !== expected) {
    const shown = typeof result === "bigint" ? `${result}n` : String(result);
    throw new Error(`case ${c}: got ${shown}, expected ${expected}`);
  }
}
