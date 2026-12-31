function check(c: number, numbers: bigint[], expected: [bigint, bigint]): void {
  const result = solution.sumProduct(numbers);
  assert.deepStrictEqual(
    result,
    expected,
    `case ${c}: got [${String(result)}], expected [${String(expected)}]`,
  );
}
