function check(c: number, brackets: string, expected: boolean): void {
  const result = solution.isNested(brackets);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`);
  }
}
