function check(c: number, n: number, expected: [number, number]): void {
  const actual = solution.evenOddPalindrome(n);
  try {
    assert.deepStrictEqual(actual, expected);
  } catch {
    throw new Error(
      `case ${c}: got ${JSON.stringify(actual)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
