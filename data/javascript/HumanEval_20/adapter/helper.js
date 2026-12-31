function check(c, numbers, expected) {
  const result = solution.findClosestElements(numbers);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every(
      (e, i) =>
        typeof result[i] === "number" &&
        (result[i] === e || Math.abs(result[i] - e) <= 1e-6 + 1e-7 * Math.abs(e)),
    );
  if (!ok) {
    const show = (v) => {
      try {
        return JSON.stringify(v) ?? String(v);
      } catch {
        return String(v);
      }
    };
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
