function check(c: number, strings: string[], substring: string, expected: string[]): void {
  const result = solution.filterBySubstring(strings, substring);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(`case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`);
  }
}
