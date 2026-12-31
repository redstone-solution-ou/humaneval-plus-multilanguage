function check(c, lst, expected) {
  const result = solution.add(lst);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
