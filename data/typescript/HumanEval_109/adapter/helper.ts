function check(c: number, arr: number[], expected: boolean): void {
  const result = solution.moveOneBall(arr);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
