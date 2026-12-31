function check(c, numbers, expected) {
  const input = JSON.stringify(numbers);
  const result = solution.largestSmallestIntegers(numbers);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!ok) {
    throw new Error(
      `case ${c}: largestSmallestIntegers(${input}) returned ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
