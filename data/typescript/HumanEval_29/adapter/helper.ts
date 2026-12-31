function check(c: number, strings: string[], prefix: string, expected: string[]): void {
  const result = solution.filterByPrefix(strings, prefix);
  const got = JSON.stringify(result);
  const want = JSON.stringify(expected);
  if (got !== want) {
    throw new Error(`case ${c}: got ${got}, expected ${want}`);
  }
}
