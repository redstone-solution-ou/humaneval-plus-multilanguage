function check(c, operations, expected) {
  const result = solution.belowZero(operations);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
