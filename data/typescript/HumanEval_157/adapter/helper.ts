function check(c: number, sideA: number, sideB: number, sideC: number, expected: boolean): void {
  const result = solution.rightAngleTriangle(sideA, sideB, sideC);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
