function check(c, arr, expected) {
  const result = solution.smallestChange(arr);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
