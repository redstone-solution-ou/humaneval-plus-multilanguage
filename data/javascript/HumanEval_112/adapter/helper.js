function check(c, s, chars, expected) {
  const result = solution.reverseDelete(s, chars);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
