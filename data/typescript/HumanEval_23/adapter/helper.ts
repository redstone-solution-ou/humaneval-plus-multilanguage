function check(c: number, string: string, expected: number): void {
  const result = solution.strlen(string);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${expected}`);
  }
}
