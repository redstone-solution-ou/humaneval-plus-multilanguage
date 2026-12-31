function check(c: number, dict: ReadonlyMap<string | number, unknown>, expected: boolean): void {
  const result = solution.checkDictCase(dict);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
