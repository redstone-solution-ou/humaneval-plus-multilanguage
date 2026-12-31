function check(c, n, expected) {
  const result = solution.carRaceCollision(n);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${String(result)} (${typeof result}), expected ${expected} (${typeof expected})`,
    );
  }
}
