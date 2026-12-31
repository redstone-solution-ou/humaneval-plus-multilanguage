function check(c, brackets, expected) {
  const result = solution.correctBracketing(brackets);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
