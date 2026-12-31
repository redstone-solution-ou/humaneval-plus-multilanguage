function check(c: number, grid: number[][], k: number, expected: number[]): void {
  const result = solution.minPath(grid, k);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
