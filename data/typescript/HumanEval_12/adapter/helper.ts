function check(c: number, strings: readonly string[], expected: string | null): void {
  const result = solution.longest(strings);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`);
  }
}
