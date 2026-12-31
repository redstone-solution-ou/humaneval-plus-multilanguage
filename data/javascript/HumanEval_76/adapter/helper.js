function check(c, x, n, expected) {
  const result = solution.isSimplePower(x, n);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
