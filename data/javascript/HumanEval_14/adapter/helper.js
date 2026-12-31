function check(c, string, expected) {
  const result = solution.allPrefixes(string);
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    throw new Error(
      `case ${c}: allPrefixes(${JSON.stringify(string)}) returned ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
