function check(c, parenString, expected) {
  const result = solution.parseNestedParens(parenString);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
