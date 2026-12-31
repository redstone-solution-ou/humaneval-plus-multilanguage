function check(c, arr, k, expected) {
  const result = solution.addElements(arr, k);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${expected}`);
  }
}
