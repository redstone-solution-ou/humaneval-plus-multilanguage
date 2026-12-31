function check(c, x, y, expected) {
  const show = (v) => (typeof v === "bigint" ? `${v}n` : `${String(v)} (${typeof v})`);
  const result = solution.add(x, y);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
