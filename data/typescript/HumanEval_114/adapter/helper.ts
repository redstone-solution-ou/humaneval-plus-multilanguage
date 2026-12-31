function check(c: number, nums: bigint[], expected: bigint): void {
  const result = solution.minSubArraySum(nums);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
