function check(c: number, arr: number[], expected: string[]): void {
  const input = JSON.stringify(arr);
  const result = solution.byLength(arr);
  assert.deepStrictEqual(
    result,
    expected,
    `case ${c}: byLength(${input}) returned ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
  );
}
