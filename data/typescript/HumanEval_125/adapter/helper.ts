function check(c: number, text: string, expected: string[] | number): void {
  const actual = solution.splitWords(text);
  assert.deepStrictEqual(
    actual,
    expected,
    `case ${c}: got ${JSON.stringify(actual)}, expected ${JSON.stringify(expected)}`,
  );
}
