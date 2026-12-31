function check(c, parenString, expected) {
  const result = solution.separateParenGroups(parenString);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((group, i) => result[i] === group);
  if (!ok) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
