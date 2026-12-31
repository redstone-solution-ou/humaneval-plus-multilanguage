function check(c, n, expected) {
  const result = solution.countUpTo(n);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(
      `case ${c}: countUpTo(${n}) returned ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
