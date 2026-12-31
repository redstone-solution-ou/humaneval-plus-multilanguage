function check(c: number, arr: number[], k: number, expected: number): void {
  const result = solution.addElements(arr, k);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${expected}`);
  }
}
