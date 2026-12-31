function check(c, xs, expected) {
  const result = solution.derivative(xs);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every(
      (e, i) =>
        typeof result[i] === "number" &&
        Math.abs(result[i] - e) <= 1e-6 + 1e-7 * Math.abs(e),
    );
  if (!ok) {
    let shown;
    try {
      shown = JSON.stringify(result);
    } catch {
      shown = String(result);
    }
    throw new Error(
      `case ${c}: got ${shown}, expected ${JSON.stringify(expected)}`,
    );
  }
}
