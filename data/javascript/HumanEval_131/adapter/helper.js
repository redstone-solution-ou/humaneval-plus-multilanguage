function check(c, n, expected) {
  const result = solution.digits(n);
  if (result !== expected) {
    const shown = typeof result === "bigint" ? `${result}n` : `${String(result)} (${typeof result})`;
    throw new Error(`case ${c}: digits(${n}n) returned ${shown}, expected ${expected}n`);
  }
}
