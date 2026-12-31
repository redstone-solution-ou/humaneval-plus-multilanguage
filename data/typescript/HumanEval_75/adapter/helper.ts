function check(c: number, a: number, expected: boolean): void {
  const result = solution.isMultiplyPrime(a);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
