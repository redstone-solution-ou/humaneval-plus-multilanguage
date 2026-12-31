function check(c, values, expected) {
  const show = (value) =>
    JSON.stringify(value, (_key, v) => {
      if (typeof v === "bigint") return `${v}n`;
      if (typeof v === "number" && !Number.isFinite(v)) return String(v);
      return v;
    });
  // Integers and strings are compared exactly, lists with floats with a tolerance.
  const hasFloats = expected.some((e) => typeof e === "number" && !Number.isInteger(e));
  const same = (r, e) => {
    if (typeof r !== typeof e) return false;
    if (r === e) return true;
    if (typeof e !== "number") return false;
    if (Number.isNaN(e)) return Number.isNaN(r);
    if (!hasFloats || !Number.isFinite(e)) return false;
    return Math.abs(r - e) <= 1e-6 + 1e-7 * Math.abs(e);
  };
  const result = solution.unique(values);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((e, i) => same(result[i], e));
  if (!ok) {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
