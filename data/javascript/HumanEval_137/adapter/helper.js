function check(c, a, b, expected) {
  const result = solution.compareOne(a, b);
  let ok = result === expected;
  if (
    !ok &&
    typeof result === "number" &&
    typeof expected === "number" &&
    Number.isFinite(expected) &&
    !Number.isInteger(expected)
  ) {
    ok = Math.abs(result - expected) <= 1e-6 + 1e-7 * Math.abs(expected);
  }
  if (!ok) {
    const show = (v) => (typeof v === "string" ? JSON.stringify(v) : String(v));
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
