function check(c: number, s: string, n: number, expected: string[]): void {
  const actual = solution.selectWords(s, n);
  assert.deepStrictEqual(
    actual,
    expected,
    `case ${c}: got ${JSON.stringify(actual)}, expected ${JSON.stringify(expected)}`,
  );
}
