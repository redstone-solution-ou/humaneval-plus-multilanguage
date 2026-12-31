function check(c, x, y, expected) {
  const result = solution.chooseNum(x, y);
  if (result !== expected) {
    throw new Error(`case ${c}: chooseNum(${x}, ${y}) returned ${String(result)}, expected ${expected}`);
  }
}
