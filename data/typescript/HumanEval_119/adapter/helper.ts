function check(c: number, parts: string[], expected: string): void {
  const result: string = solution.matchParens(parts);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
