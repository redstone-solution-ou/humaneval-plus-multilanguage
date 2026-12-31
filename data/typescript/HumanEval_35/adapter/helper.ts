function check(c: number, numbers: number[], expected: number): void {
  const result = solution.maxElement(numbers);
  const close =
    result === expected ||
    Math.abs(result - expected) <= 1e-6 + 1e-7 * Math.abs(expected);
  if (!close) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
