function check(c: number, numbers: (number | bigint)[], expected: bigint): void {
  const result = solution.doubleTheDifference(numbers);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
