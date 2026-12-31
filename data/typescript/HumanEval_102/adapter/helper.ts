function check(c: number, x: number, y: number, expected: number): void {
  const result = solution.chooseNum(x, y);
  if (result !== expected) {
    throw new Error(`case ${c}: chooseNum(${x}, ${y}) returned ${result}, expected ${expected}`);
  }
}
