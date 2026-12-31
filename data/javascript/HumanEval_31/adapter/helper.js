function check(c, n, expected) {
  const result = solution.isPrime(n);
  if (result !== expected) {
    throw new Error(`case ${c}: isPrime(${n}) returned ${String(result)}, expected ${expected}`);
  }
}
