function check(c, n, expected) {
  const result = solution.makeAPile(n);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!ok) {
    throw new Error(
      `case ${c}: makeAPile(${n}) returned ${inspectValue(result)}, expected ${inspectValue(expected)}`,
    );
  }
}

function inspectValue(value) {
  if (Array.isArray(value)) {
    return `[${Array.from(value, inspectValue).join(", ")}]`;
  }
  if (typeof value === "bigint") {
    return `${value}n`;
  }
  if (typeof value === "string") {
    return JSON.stringify(value);
  }
  return String(value);
}
