function check(c, n, expected) {
  const result = solution.tri(n);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every(
      (e, i) =>
        typeof result[i] === "number" &&
        Math.abs(result[i] - e) <= 1e-6 + 1e-7 * Math.abs(e),
    );
  if (!ok) {
    const shown = Array.isArray(result) ? `[${result.join(", ")}]` : String(result);
    throw new Error(`case ${c}: got ${shown}, expected [${expected.join(", ")}]`);
  }
}
