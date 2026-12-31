function check(c, numbers, expected) {
  const result = solution.rescaleToUnit(numbers);
  const close = (a, b) =>
    typeof a === "number" &&
    (Object.is(a, b) || a === b || Math.abs(a - b) <= 1e-6 + 1e-7 * Math.abs(b));
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((e, i) => close(result[i], e));
  if (!ok) {
    const show = (v) =>
      Array.isArray(v) ? `[${Array.from(v, String).join(", ")}]` : String(v);
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
