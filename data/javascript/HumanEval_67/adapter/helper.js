function check(c, s, n, expected) {
  const result = solution.fruitDistribution(s, n);
  if (typeof result !== "number" || result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${expected}`);
  }
}
