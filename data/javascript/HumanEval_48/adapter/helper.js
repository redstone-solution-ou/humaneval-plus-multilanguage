function check(c, text, expected) {
  const result = solution.isPalindrome(text);
  if (result !== expected) {
    throw new Error(
      `case ${c}: isPalindrome(${JSON.stringify(text)}) returned ${String(result)}, expected ${String(expected)}`
    );
  }
}
