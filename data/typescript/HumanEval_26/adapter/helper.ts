function check(c: number, numbers: number[], expected: number[]): void {
  const input = JSON.stringify(numbers);
  const result = solution.removeDuplicates(numbers);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!ok) {
    throw new Error(
      `case ${c}: removeDuplicates(${input}) returned ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
