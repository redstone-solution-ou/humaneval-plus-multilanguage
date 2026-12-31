function check(c, arr, expected) {
  const result = solution.pluck(arr);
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
  return typeof value === "string" ? JSON.stringify(value) : String(value);
}
