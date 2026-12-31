function check(c: number, planet1: string, planet2: string, expected: string[]): void {
  const result = solution.bf(planet1, planet2);
  const same =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((planet, i) => result[i] === planet);
  if (!same) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
