function check(c: number, n: bigint, expected: bigint[]): void {
  const actual = solution.getOddCollatz(n);
  const matches =
    Array.isArray(actual) &&
    actual.length === expected.length &&
    expected.every((value, i) => actual[i] === value);
  if (!matches) {
    const shown = Array.isArray(actual) ? `[${actual.join(", ")}]` : String(actual);
    throw new Error(`case ${c}: got ${shown}, expected [${expected.join(", ")}]`);
  }
}
