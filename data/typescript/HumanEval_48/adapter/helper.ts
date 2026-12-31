function check(c: number, text: string, expected: boolean): void {
  const result = solution.isPalindrome(text);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
