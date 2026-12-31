function check(c, s, expected) {
  const result = solution.vowelsCount(s);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${typeof result} ${String(result)}, expected ${expected}`,
    );
  }
}
