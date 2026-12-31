function check(c: number, arr: number[], expected: number[]): void {
  const result = solution.sortArray(arr);
  assert.deepStrictEqual(
    result,
    expected,
    `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
  );
}
