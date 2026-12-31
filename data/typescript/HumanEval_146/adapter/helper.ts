function check(c: number, nums: number[], expected: number): void {
  const shown = JSON.stringify(nums);
  const result = solution.specialFilter(nums);
  if (result !== expected) {
    throw new Error(`case ${c}: specialFilter(${shown}) returned ${String(result)}, expected ${expected}`);
  }
}
