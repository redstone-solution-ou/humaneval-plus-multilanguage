function check(c, n, expected) {
  const result = solution.startsOneEnds(n);
  if (result !== expected) {
    throw new Error(
      `case ${c}: startsOneEnds(${n}) returned ${String(result)} (${typeof result}), expected ${String(expected)} (${typeof expected})`
    );
  }
}
