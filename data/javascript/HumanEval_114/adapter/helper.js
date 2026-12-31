function check(c, nums, expected) {
  const result = solution.minSubArraySum(nums);
  if (result !== expected) {
    const show = (value) => (typeof value === "bigint" ? `${value}n` : String(value));
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
