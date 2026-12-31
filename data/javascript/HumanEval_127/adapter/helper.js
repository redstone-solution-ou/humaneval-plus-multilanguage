function check(c, interval1, interval2, expected) {
  const result = solution.intersection(interval1, interval2);
  if (result !== expected) {
    let shown;
    try {
      shown = typeof result === "string" ? JSON.stringify(result) : String(result);
    } catch {
      shown = typeof result;
    }
    throw new Error(`case ${c}: got ${shown}, expected ${JSON.stringify(expected)}`);
  }
}
