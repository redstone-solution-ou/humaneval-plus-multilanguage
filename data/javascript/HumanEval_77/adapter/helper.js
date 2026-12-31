function check(c, a, expected) {
  const result = solution.isCube(a);
  if (result !== expected) {
    throw new Error(`case ${c}: isCube(${a}n) returned ${String(result)}, expected ${expected}`);
  }
}
