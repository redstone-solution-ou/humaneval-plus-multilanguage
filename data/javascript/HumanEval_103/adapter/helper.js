function check(c, n, m, expected) {
  const show = (v) => (typeof v === "string" ? JSON.stringify(v) : String(v));
  const result = solution.roundedAvg(n, m);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
