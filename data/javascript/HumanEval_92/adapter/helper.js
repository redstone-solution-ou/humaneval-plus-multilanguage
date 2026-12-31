function check(c, x, y, z, expected) {
  const result = solution.anyInt(x, y, z);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
