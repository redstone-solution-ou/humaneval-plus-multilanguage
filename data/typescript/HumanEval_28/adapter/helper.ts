function check(c: number, strings: readonly string[], expected: string): void {
  const result: string = solution.concatenate(strings);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
