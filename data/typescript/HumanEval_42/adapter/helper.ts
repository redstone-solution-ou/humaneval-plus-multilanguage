function check(c: number, numbers: number[], expected: number[]): void {
  const result = solution.incrList(numbers);
  // Lists of integers are compared exactly, lists with fractions within a tolerance.
  const exact = expected.every((e) => Number.isInteger(e));
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((e, i) => {
      const r: unknown = result[i];
      if (typeof r !== "number") return false;
      return r === e || (!exact && Math.abs(r - e) <= 1e-6 + 1e-7 * Math.abs(e));
    });
  if (!ok) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
