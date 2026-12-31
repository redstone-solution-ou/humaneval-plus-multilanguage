function check(c, arr, expected) {
  const result = solution.canArrange(arr);
  if (result !== expected) {
    const shown = typeof result === "bigint" ? `${result}n` : JSON.stringify(result);
    throw new Error(`case ${c}: got ${shown}, expected ${expected}`);
  }
}
