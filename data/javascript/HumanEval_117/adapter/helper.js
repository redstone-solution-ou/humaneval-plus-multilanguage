function check(c, s, n, expected) {
  const result = solution.selectWords(s, n);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(
      `case ${c}: selectWords(${JSON.stringify(s)}, ${n}) returned ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
