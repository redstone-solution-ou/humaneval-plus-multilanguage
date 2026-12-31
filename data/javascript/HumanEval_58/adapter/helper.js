function check(c, l1, l2, expected) {
  const result = solution.common(l1, l2);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!ok) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
