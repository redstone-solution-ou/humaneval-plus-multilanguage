function check(c: number, lst: number[][], x: number, expected: [number, number][]): void {
  const actual = solution.getRow(lst, x);
  try {
    assert.deepStrictEqual(actual, expected);
  } catch {
    throw new Error(`case ${c}: got ${JSON.stringify(actual)}, expected ${JSON.stringify(expected)}`);
  }
}
