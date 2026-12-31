function check(c: number, n: number, expected: boolean): void {
  const result = solution.isPrime(n);
  if (result !== expected) {
    throw new Error(`case ${c}: isPrime(${n}) returned ${String(result)}, expected ${String(expected)}`);
  }
}
