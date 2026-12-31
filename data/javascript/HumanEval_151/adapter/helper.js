function check(c, numbers, expected) {
  const result = solution.doubleTheDifference(numbers);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${expected}`);
  }
}
