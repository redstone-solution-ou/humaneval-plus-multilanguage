function check(c: number, arr: bigint[], expected: number): void {
  const result = solution.countNums(arr);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
