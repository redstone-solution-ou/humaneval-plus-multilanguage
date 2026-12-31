function check(c, numbers, expected) {
  const show = (v) =>
    Array.isArray(v) ? `[${v.map(String).join(", ")}]` : String(v);
  const close = (a, b) =>
    typeof a === "number" &&
    (Object.is(a, b) ||
      (Number.isFinite(a) &&
        Number.isFinite(b) &&
        Math.abs(a - b) <= 1e-6 + 1e-7 * Math.abs(b)));
  const result = solution.sortThird(numbers);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((e, i) => close(result[i], e));
  if (!ok) {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
