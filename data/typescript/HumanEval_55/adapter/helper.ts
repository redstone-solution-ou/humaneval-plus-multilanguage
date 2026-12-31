function check(c: number, n: number, expected: bigint): void {
  const result = solution.fib(n);
  if (result !== expected) {
    throw new Error(`case ${c}: fib(${n}) returned ${String(result)}, expected ${String(expected)}`);
  }
}
