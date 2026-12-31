function check(c, strings, prefix, expected) {
  const result = solution.filterByPrefix(strings, prefix);
  let equal = true;
  try {
    assert.deepStrictEqual(result, expected);
  } catch {
    equal = false;
  }
  if (!equal) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
