function check(c, s0, s1, expected) {
  const result = solution.sameChars(s0, s1);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
