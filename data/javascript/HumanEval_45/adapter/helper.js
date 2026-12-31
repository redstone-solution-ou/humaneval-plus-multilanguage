function check(c, a, h, expected) {
  const result = solution.triangleArea(a, h);
  let ok = false;
  if (typeof result === "number") {
    ok = Number.isFinite(expected)
      ? Math.abs(result - expected) <= 1e-6 + 1e-7 * Math.abs(expected)
      : Object.is(result, expected);
  }
  if (!ok) {
    const shown = typeof result === "number" ? String(result) : `${typeof result} ${String(result)}`;
    throw new Error(`case ${c}: got ${shown}, expected ${expected}`);
  }
}
