function check(c, numbers, expected) {
  const show = (v) => (Array.isArray(v) ? `[${v.map(String).join(", ")}]` : String(v));
  const result = solution.incrList(numbers);
  // Lists of integers are compared exactly, lists with fractions with a tolerance.
  const exact = expected.every(Number.isInteger);
  const same = (r, e) =>
    typeof r === "number" &&
    (r === e || (!exact && Math.abs(r - e) <= 1e-6 + 1e-7 * Math.abs(e)));
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((e, i) => same(result[i], e));
  if (!ok) {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
