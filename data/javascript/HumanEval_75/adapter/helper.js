function check(c, a, expected) {
  const result = solution.isMultiplyPrime(a);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
