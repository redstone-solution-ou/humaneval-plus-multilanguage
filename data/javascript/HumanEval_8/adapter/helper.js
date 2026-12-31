function check(c, numbers, expected) {
  const show = (value) =>
    JSON.stringify(value, (_key, v) => (typeof v === "bigint" ? `${v}n` : v));
  const result = solution.sumProduct(numbers);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!ok) {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
