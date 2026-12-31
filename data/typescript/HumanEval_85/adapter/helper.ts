function check(c: number, lst: number[], expected: number): void {
  const input = JSON.stringify(lst);
  const result = solution.add(lst);
  if (result !== expected) {
    throw new Error(`case ${c}: add(${input}) returned ${String(result)}, expected ${expected}`);
  }
}
