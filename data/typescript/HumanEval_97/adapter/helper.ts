function check(c: number, a: number, b: number, expected: number): void {
  const result = solution.multiply(a, b);
  if (result !== expected) {
    throw new Error(`case ${c}: multiply(${a}, ${b}) returned ${result}, expected ${expected}`);
  }
}
