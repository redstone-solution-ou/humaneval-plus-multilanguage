function check(c: number, s: string, chars: string, expected: [string, boolean]): void {
  const result: readonly unknown[] = solution.reverseDelete(s, chars);
  if (
    !Array.isArray(result) ||
    result.length !== 2 ||
    result[0] !== expected[0] ||
    result[1] !== expected[1]
  ) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
