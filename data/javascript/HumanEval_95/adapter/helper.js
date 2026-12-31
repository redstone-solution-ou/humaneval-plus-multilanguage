function check(c, dict, expected) {
  const result = solution.checkDictCase(dict);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
