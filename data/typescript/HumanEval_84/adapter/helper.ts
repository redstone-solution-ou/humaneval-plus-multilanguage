function check(c: number, n: number, expected: string): void {
  const result = solution.solve(n);
  if (result !== expected) {
    throw new Error(
      `case ${c}: solve(${n}) returned ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
