function check(c, parts, expected) {
  const input = JSON.stringify(parts);
  const result = solution.matchParens(parts);
  if (result !== expected) {
    throw new Error(
      `case ${c}: matchParens(${input}) returned ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
