function check(c, n, expected) {
  const show = (value) => {
    if (Array.isArray(value)) return `[${value.map(show).join(", ")}]`;
    return typeof value === "bigint" ? `${value}n` : String(value);
  };
  const result = solution.getOddCollatz(n);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!ok) {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
