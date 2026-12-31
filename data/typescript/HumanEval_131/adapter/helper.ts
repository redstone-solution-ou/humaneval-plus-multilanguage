function check(c: number, n: bigint, expected: bigint): void {
  const result: bigint = solution.digits(n);
  assert.ok(
    result === expected,
    `case ${c}: digits(${n}) returned ${String(result)}, expected ${expected}`,
  );
}
