function check(c: number, numbers: number[], expected: number[]): void {
  const shown = JSON.stringify(numbers);
  const result = solution.strangeSortList(numbers);
  const same =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!same) {
    throw new Error(
      `case ${c}: strangeSortList(${shown}) returned ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
