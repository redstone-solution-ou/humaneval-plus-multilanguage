function check(c, date, expected) {
  const result = solution.validDate(date);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${String(result)}, expected ${String(expected)}`);
  }
}
