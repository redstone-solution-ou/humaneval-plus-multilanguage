function check(c, numbers, expected) {
  const result = solution.search(numbers);
  if (result !== expected) {
    const shown = typeof result === "bigint" ? `${result}n` : JSON.stringify(result);
    throw new Error(`case ${c}: got ${shown}, expected ${expected}`);
  }
}
