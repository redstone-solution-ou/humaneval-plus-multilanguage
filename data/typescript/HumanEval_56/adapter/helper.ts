function check(c: number, brackets: string, expected: boolean): void {
  const result: boolean = solution.correctBracketing(brackets);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
