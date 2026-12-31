function check(c: number, n: number, expected: number[]): void {
  const result = solution.factorize(n);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(
      `case ${c}: factorize(${n}) returned ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
