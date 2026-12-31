function check(c: number, numbers: number[], expected: boolean): void {
  const input = JSON.stringify(numbers);
  const result = solution.isSorted(numbers);
  if (result !== expected) {
    throw new Error(`case ${c}: isSorted(${input}) returned ${String(result)}, expected ${String(expected)}`);
  }
}
