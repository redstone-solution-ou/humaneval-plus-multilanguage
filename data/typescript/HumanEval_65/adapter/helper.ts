function check(c: number, x: bigint, shift: bigint, expected: string): void {
  const result = solution.circularShift(x, shift);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
