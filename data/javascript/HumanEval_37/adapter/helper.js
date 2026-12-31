function check(c, numbers, expected) {
  const result = solution.sortEven(numbers);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every(
      (e, i) =>
        typeof result[i] === "number" &&
        Math.abs(result[i] - e) <= 1e-6 + 1e-7 * Math.abs(e),
    );
  if (!ok) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
