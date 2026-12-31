function check(c: number, lst: string[], expected: string[]): void {
  const result = solution.sortedListSum(lst);
  assert.deepStrictEqual(
    result,
    expected,
    `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
  );
}
