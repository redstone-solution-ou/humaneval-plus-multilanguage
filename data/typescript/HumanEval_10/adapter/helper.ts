function check(c: number, text: string, expected: string): void {
  const result = solution.makePalindrome(text);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
