function check(c: number, n: number, p: number, expected: number): void {
  const result = solution.modp(n, p);
  if (result !== expected) {
    throw new Error(`case ${c}: modp(${n}, ${p}) returned ${String(result)}, expected ${expected}`);
  }
}
