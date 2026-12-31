function check(c, sideA, sideB, sideC, expected) {
  const result = solution.rightAngleTriangle(sideA, sideB, sideC);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
