function check(c: number, xs: number[], expected: number[]): void {
  const result = solution.derivative(xs);
  const matches =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((e, i) => {
      const r: unknown = result[i];
      return typeof r === "number" && Math.abs(r - e) <= 1e-6 + 1e-7 * Math.abs(e);
    });
  if (!matches) {
    throw new Error(`case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`);
  }
}
