function check(c: number, num: bigint, expected: [number, number]): void {
  const result: readonly number[] = solution.evenOddCount(num);
  const same =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!same) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
