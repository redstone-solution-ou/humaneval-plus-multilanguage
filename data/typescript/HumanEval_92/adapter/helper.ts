function check(
  c: number,
  x: number | bigint,
  y: number | bigint,
  z: number | bigint,
  expected: boolean,
): void {
  const result = solution.anyInt(x, y, z);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
