function check(c: number, operations: number[], expected: boolean): void {
  const result = solution.belowZero(operations);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
