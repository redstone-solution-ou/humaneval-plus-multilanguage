function check(c: number, parenString: string, expected: number[]): void {
  const result = solution.parseNestedParens(parenString);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
