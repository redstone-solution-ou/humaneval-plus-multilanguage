function check(c, lst1, lst2, expected) {
  const result = solution.totalMatch(lst1, lst2);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((item, i) => result[i] === item);
  if (!ok) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
