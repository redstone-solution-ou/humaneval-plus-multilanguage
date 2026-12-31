function check(c, n, p, expected) {
  const result = solution.modp(n, p);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)} (${typeof result}), expected ${expected}`);
  }
}
