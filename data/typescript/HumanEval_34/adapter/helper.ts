type Value = number | string | boolean;

function sameValue(result: Value | undefined, expected: Value): boolean {
  if (result === expected || Object.is(result, expected)) {
    return true;
  }
  if (typeof result !== "number" || typeof expected !== "number") {
    return false;
  }
  // Integers and non-finite numbers must match exactly.
  if (!Number.isFinite(expected) || Number.isInteger(expected)) {
    return false;
  }
  return Math.abs(result - expected) <= 1e-6 + 1e-7 * Math.abs(expected);
}

function check(c: number, l: readonly Value[], expected: readonly Value[]): void {
  const result: Value[] = solution.unique<Value>(l);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((e, i) => sameValue(result[i], e));
  if (!ok) {
    throw new Error(`case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`);
  }
}
