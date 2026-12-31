function check(c: number, numbers: number[], expected: boolean): void {
  const result = solution.triplesSumToZero(numbers);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
