function check(c: number, numbers: number[], expected: number[]): void {
  const result = solution.rescaleToUnit(numbers);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((e, i) => {
      const r = result[i];
      return (
        typeof r === "number" &&
        (Object.is(r, e) || Math.abs(r - e) <= 1e-6 + 1e-7 * Math.abs(e))
      );
    });
  if (!ok) {
    const shown = Array.isArray(result) ? `[${result.join(", ")}]` : String(result);
    throw new Error(`case ${c}: got ${shown}, expected [${expected.join(", ")}]`);
  }
}
