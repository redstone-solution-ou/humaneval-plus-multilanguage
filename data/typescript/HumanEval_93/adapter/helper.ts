function check(c: number, message: string, expected: string): void {
  const result = solution.encode(message);
  if (result !== expected) {
    throw new Error(
      `case ${c}: encode returned ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
