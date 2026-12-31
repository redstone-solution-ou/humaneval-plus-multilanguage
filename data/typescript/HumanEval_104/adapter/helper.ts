function check(c: number, x: number[], expected: number[]): void {
  const result = solution.uniqueDigits(x);
  assert.deepStrictEqual(
    result,
    expected,
    `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
  );
}
