function check(c: number, n: bigint, expected: bigint): void {
  const result = solution.carRaceCollision(n);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${result}, expected ${expected}`);
  }
}
