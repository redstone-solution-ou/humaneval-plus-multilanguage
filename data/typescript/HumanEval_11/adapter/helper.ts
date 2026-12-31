function check(c: number, a: string, b: string, expected: string): void {
  const result = solution.stringXor(a, b);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
