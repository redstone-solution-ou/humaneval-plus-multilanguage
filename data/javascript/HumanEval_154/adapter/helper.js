function check(c, a, b, expected) {
  const result = solution.cycpatternCheck(a, b);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
