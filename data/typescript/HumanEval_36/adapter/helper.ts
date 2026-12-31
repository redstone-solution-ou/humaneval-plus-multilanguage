function check(c: number, n: number, expected: number): void {
  const result = solution.fizzBuzz(n);
  if (result !== expected) {
    throw new Error(`case ${c}: fizzBuzz(${n}) returned ${String(result)}, expected ${expected}`);
  }
}
