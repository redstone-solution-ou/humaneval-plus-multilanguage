function check(c: number, numbers: number[], expected: number[]): void {
  const result = solution.rollingMax(numbers);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
