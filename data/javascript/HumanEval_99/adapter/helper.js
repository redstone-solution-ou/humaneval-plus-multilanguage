function check(c, value, expected) {
  const result = solution.closestInteger(value);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${String(result)} (${typeof result}), expected ${String(expected)} (${typeof expected})`,
    );
  }
}
