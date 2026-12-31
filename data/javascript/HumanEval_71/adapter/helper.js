function check(c, sideA, sideB, sideC, expected) {
  const result = solution.triangleArea(sideA, sideB, sideC);
  const ok =
    typeof result === "number" &&
    Math.abs(result - expected) <= 1e-6 + 1e-7 * Math.abs(expected);
  if (!ok) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${expected}`);
  }
}
