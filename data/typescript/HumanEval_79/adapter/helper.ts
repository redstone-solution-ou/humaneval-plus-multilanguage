function check(c: number, decimal: bigint, expected: string): void {
  const result = solution.decimalToBinary(decimal);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
