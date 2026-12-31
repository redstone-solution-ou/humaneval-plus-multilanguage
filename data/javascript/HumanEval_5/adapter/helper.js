function check(c, numbers, delimiter, expected) {
  const result = solution.intersperse(numbers, delimiter);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!ok) {
    throw new Error(
      `case ${c}: got ${inspect(result)}, expected ${inspect(expected)}`,
    );
  }
}

function inspect(value) {
  if (Array.isArray(value)) {
    return `[${Array.from(value, inspect).join(", ")}]`;
  }
  return typeof value === "bigint" ? `${value}n` : String(value);
}
