function check(c: number, nums: number[], expected: number): void {
  const result = solution.skjkasdkd(nums);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${result}, expected ${expected}`);
  }
}
