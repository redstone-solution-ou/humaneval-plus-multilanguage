function check(c: number, date: string, expected: boolean): void {
  const result = solution.validDate(date);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
