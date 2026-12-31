function check(c, n, expected) {
  const result = solution.fizzBuzz(n);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
