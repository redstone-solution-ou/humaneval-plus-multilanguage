function check(c, planet1, planet2, expected) {
  const result = solution.planetsBetween(planet1, planet2);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((planet, i) => result[i] === planet);
  if (!ok) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
