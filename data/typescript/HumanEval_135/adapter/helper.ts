function check(c: number, arr: number[], expected: number): void {
  const shown = JSON.stringify(arr);
  const result = solution.canArrange(arr);
  if (result !== expected) {
    throw new Error(`case ${c}: canArrange(${shown}) returned ${result}, expected ${expected}`);
  }
}
