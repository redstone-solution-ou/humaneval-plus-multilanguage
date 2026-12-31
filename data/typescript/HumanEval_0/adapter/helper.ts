function check(c: number, numbers: number[], threshold: number, expected: boolean): void {
  const result = solution.hasCloseElements(numbers, threshold);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
