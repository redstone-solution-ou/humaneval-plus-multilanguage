function check(c, numbers, threshold, expected) {
  const result = solution.belowThreshold(numbers, threshold);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
