function format(value) {
  if (Array.isArray(value)) {
    return `[${value.map(format).join(", ")}]`;
  }
  return typeof value === "bigint" ? `${value}n` : String(value);
}

function check(c, array, expected) {
  const result = solution.sortArray(array);
  const equal =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!equal) {
    throw new Error(
      `case ${c}: got ${format(result)}, expected ${format(expected)}`,
    );
  }
}
