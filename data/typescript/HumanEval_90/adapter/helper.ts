function check(c: number, numbers: number[], expected: number | null): void {
  const result = solution.nextSmallest(numbers);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
