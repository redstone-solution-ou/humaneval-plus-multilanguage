function check(c: number, n: number, expected: bigint): void {
  const result = solution.fibfib(n);
  if (result !== expected) {
    throw new Error(`case ${c}: fibfib(${n}) returned ${result}, expected ${expected}`);
  }
}
