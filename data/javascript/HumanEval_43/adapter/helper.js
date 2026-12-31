function check(c, numbers, expected) {
  const input = JSON.stringify(numbers);
  const result = solution.pairsSumToZero(numbers);
  if (result !== expected) {
    throw new Error(
      `case ${c}: pairsSumToZero(${input}) returned ${String(result)}, expected ${String(expected)}`,
    );
  }
}
