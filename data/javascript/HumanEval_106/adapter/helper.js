function formatValue(value) {
  if (Array.isArray(value)) {
    return `[${value.map(formatValue).join(", ")}]`;
  }
  if (typeof value === "bigint") {
    return `${value}n`;
  }
  if (typeof value === "string") {
    return JSON.stringify(value);
  }
  return String(value);
}

function check(c, n, expected) {
  const result = solution.f(n);
  const matches =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!matches) {
    throw new Error(
      `case ${c}: got ${formatValue(result)}, expected ${formatValue(expected)}`,
    );
  }
}
