function closeTo(result: number, expected: number): boolean {
  if (typeof result !== "number") {
    return false;
  }
  if (result === expected || (Number.isNaN(result) && Number.isNaN(expected))) {
    return true;
  }
  if (!Number.isFinite(result) || !Number.isFinite(expected)) {
    return false;
  }
  return Math.abs(result - expected) <= 1e-6 + 1e-7 * Math.abs(expected);
}

function check(c: number, l: number[], expected: number[]): void {
  const result = solution.sortThird(l);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((e, i) => closeTo(result[i], e));
  if (!ok) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
