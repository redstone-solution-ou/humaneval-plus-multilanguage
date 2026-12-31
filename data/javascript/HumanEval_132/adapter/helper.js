function check(c, string, expected) {
  const result = solution.isNested(string);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
