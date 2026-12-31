function check(c, n, expected) {
  const result = solution.fib(n);
  if (result !== expected) {
    throw new Error(
      `case ${c}: fib(${n}) returned ${String(result)} (${typeof result}), expected ${String(expected)} (${typeof expected})`,
    );
  }
}
