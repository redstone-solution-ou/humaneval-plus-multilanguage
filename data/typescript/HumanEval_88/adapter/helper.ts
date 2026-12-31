function check(c: number, array: bigint[], expected: bigint[]): void {
  const format = (values: bigint[]): string =>
    Array.isArray(values) ? `[${values.map((v) => `${v}n`).join(", ")}]` : String(values);
  const result = solution.sortArray(array);
  assert.deepStrictEqual(
    result,
    expected,
    `case ${c}: got ${format(result)}, expected ${format(expected)}`,
  );
}
