function check(c, number, expected) {
  const result = solution.intToMiniRoman(number);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${typeof result === "string" ? JSON.stringify(result) : String(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
