function check(c: number, numbers: number[], expected: [number, number]): void {
  const result = solution.findClosestElements(numbers);
  const close = (a: number, b: number): boolean =>
    a === b || Math.abs(a - b) <= 1e-6 + 1e-7 * Math.abs(b);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((e, i) => typeof result[i] === "number" && close(result[i]!, e));
  if (!ok) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
