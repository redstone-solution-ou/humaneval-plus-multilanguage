function check(c: number, numbers: number[], expected: number): void {
  const result = solution.sumSquares(numbers);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
