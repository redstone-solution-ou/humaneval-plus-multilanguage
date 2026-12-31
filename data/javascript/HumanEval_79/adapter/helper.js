function check(c, decimal, expected) {
  const result = solution.decimalToBinary(decimal);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${String(result)} (${typeof result}), expected ${expected} (string)`,
    );
  }
}
