function check(c, numbers, expected) {
  const input = JSON.stringify(numbers);
  const result = solution.meanAbsoluteDeviation(numbers);
  const ok =
    typeof result === "number" &&
    (Object.is(result, expected) ||
      Math.abs(result - expected) <= 1e-6 + 1e-7 * Math.abs(expected));
  if (!ok) {
    throw new Error(
      `case ${c}: meanAbsoluteDeviation(${input}) returned ${String(result)}, expected ${expected}`,
    );
  }
}
