function check(c, n, expected) {
  const actual = solution.factorize(n);
  try {
    assert.deepStrictEqual(actual, expected);
  } catch {
    throw new Error(`case ${c}: got ${JSON.stringify(actual)}, expected ${JSON.stringify(expected)}`);
  }
}
