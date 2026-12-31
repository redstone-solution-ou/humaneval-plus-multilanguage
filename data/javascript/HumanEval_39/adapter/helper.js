function check(c, n, expected) {
  const show = (v) => (typeof v === "bigint" ? `${v}n` : String(v));
  const result = solution.primeFib(n);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
