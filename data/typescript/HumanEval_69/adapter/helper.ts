function check(c: number, lst: number[], expected: number): void {
  const result = solution.search(lst);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${expected}`);
  }
}
