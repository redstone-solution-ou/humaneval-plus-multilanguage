function check(c, n, expected) {
  const show = (v) => (typeof v === "bigint" ? `${v}n` : `${String(v)} (${typeof v})`);
  const result = solution.specialFactorial(n);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
