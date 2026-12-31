function check(c, grid, capacity, expected) {
  const result = solution.maxFill(grid, capacity);
  if (result !== expected) {
    const shown = typeof result === "number" ? String(result) : `${typeof result} ${String(result)}`;
    throw new Error(`case ${c}: got ${shown}, expected ${expected}`);
  }
}
