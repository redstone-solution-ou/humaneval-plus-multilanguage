function check(c, a, b, expected) {
  const result = solution.multiply(a, b);
  if (result !== expected) {
    const shown = typeof result === "bigint" ? `${result}n` : String(result);
    throw new Error(`case ${c}: multiply(${a}, ${b}) returned ${shown}, expected ${expected}`);
  }
}
