function check(c: number, numbers: number[], delimiter: number, expected: number[]): void {
  const shown = `intersperse(${JSON.stringify(numbers)}, ${delimiter})`;
  const result = solution.intersperse(numbers, delimiter);
  const matches =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, index) => result[index] === value);
  if (!matches) {
    throw new Error(
      `case ${c}: ${shown} returned ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
