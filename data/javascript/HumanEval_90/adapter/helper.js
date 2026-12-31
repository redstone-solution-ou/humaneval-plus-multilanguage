function check(c, numbers, expected) {
  const result = solution.nextSmallest(numbers);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
