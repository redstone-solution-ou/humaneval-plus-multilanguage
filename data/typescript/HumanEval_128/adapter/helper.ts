function check(c: number, arr: number[], expected: number | null): void {
  const result = solution.prodSigns(arr);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
