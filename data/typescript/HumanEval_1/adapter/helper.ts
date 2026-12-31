function check(c: number, parenString: string, expected: string[]): void {
  const result = solution.separateParenGroups(parenString);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
