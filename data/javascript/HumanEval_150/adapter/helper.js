function check(c, n, x, y, expected) {
  const result = solution.xOrY(n, x, y);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
