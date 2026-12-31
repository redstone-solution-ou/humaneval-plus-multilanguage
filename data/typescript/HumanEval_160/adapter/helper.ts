function check(c: number, operators: solution.Operator[], operands: number[], expected: bigint): void {
  const result = solution.doAlgebra(operators, operands);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
