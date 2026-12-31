function check(c: number, grid: number[][], capacity: number, expected: number): void {
  const result = solution.maxFill(grid, capacity);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${expected}`);
  }
}
