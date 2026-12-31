function check(c, n, expected) {
  const result = solution.fibfib(n);
  if (result !== expected) {
    throw new Error(
      `case ${c}: fibfib(${n}) returned ${String(result)} (${typeof result}), expected ${String(expected)} (${typeof expected})`,
    );
  }
}
