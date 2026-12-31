function check(c, n, expected) {
  const result = solution.isEqualToSumEven(n);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
