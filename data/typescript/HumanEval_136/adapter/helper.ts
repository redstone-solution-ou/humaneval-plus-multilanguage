function check(c: number, lst: number[], expected: [number | null, number | null]): void {
  const result = solution.largestSmallestIntegers(lst);
  const ok =
    Array.isArray(result) &&
    result.length === 2 &&
    result[0] === expected[0] &&
    result[1] === expected[1];
  if (!ok) {
    throw new Error(`case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`);
  }
}
