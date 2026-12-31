function check(c, numbers, expected) {
  const result = solution.maxElement(numbers);
  const ok =
    typeof result === "number" &&
    (result === expected ||
      Math.abs(result - expected) <= 1e-6 + 1e-7 * Math.abs(expected));
  if (!ok) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${expected}`);
  }
}
