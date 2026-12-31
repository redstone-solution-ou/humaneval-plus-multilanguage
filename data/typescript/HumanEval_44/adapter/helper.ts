function check(c: number, x: number, base: number, expected: string): void {
  const result = solution.changeBase(x, base);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
