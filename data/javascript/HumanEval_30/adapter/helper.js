function check(c, numbers, expected) {
  const show = (value) =>
    JSON.stringify(value, (_, v) => (typeof v === "bigint" ? `${v}n` : v));
  const close = (a, b) =>
    typeof a === "number" &&
    (a === b || Math.abs(a - b) <= 1e-6 + 1e-7 * Math.abs(b));
  const result = solution.getPositive(numbers);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((e, i) => close(result[i], e));
  if (!ok) {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
