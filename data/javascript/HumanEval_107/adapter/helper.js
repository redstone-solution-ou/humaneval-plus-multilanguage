function check(c, n, expected) {
  const result = solution.evenOddPalindrome(n);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!ok) {
    const shown = typeof result === "bigint" ? `${result}n` : JSON.stringify(result, (_, v) => (typeof v === "bigint" ? `${v}n` : v));
    throw new Error(`case ${c}: got ${shown}, expected ${JSON.stringify(expected)}`);
  }
}
