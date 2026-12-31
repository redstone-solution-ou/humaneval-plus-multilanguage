function check(c: number, a: number, b: number, expected: number[]): void {
  const result = solution.generateIntegers(a, b);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
