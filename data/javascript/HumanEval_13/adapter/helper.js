function check(c, a, b, expected) {
  const result = solution.greatestCommonDivisor(a, b);
  if (result !== expected) {
    const shown = typeof result === "bigint" ? `${result}n` : String(result);
    throw new Error(`case ${c}: got ${shown}, expected ${expected}`);
  }
}
