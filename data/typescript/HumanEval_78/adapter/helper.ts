function check(c: number, num: string, expected: number): void {
  const result = solution.hexKey(num);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${expected}`);
  }
}
