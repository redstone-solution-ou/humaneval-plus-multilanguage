function check(c, nums, expected) {
  const input = JSON.stringify(nums);
  const result = solution.specialFilter(nums);
  if (result !== expected) {
    const shown = typeof result === "bigint" ? `${result}n` : JSON.stringify(result);
    throw new Error(`case ${c}: specialFilter(${input}) returned ${shown}, expected ${expected}`);
  }
}
