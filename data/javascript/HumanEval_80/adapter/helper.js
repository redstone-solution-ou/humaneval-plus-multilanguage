function check(c, s, expected) {
  const result = solution.isHappy(s);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
