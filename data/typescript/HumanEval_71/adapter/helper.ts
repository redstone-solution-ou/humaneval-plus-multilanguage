function check(c: number, sideA: number, sideB: number, sideC: number, expected: number): void {
  const result = solution.triangleArea(sideA, sideB, sideC);
  const tolerance = 1e-6 + 1e-7 * Math.abs(expected);
  if (typeof result !== "number" || !(Math.abs(result - expected) <= tolerance)) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
