function check(c, x, shift, expected) {
  const result = solution.circularShift(x, shift);
  if (result !== expected) {
    const shown = typeof result === "string" ? JSON.stringify(result) : `${typeof result} ${String(result)}`;
    throw new Error(`case ${c}: got ${shown}, expected ${JSON.stringify(expected)}`);
  }
}
