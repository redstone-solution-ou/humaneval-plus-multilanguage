function check(c: number, numbers: string, expected: string): void {
  const result = solution.sortNumbers(numbers);
  assert.ok(
    result === expected,
    `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
  );
}
