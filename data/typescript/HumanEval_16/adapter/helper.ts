function check(c: number, text: string, expected: number): void {
  const result = solution.countDistinctCharacters(text);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${expected}`);
  }
}
