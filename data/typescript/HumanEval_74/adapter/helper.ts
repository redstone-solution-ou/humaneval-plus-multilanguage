function check(c: number, lst1: string[], lst2: string[], expected: string[]): void {
  const result = solution.totalMatch(lst1, lst2);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
