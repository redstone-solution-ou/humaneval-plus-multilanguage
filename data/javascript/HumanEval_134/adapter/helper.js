function check(c, txt, expected) {
  const result = solution.checkIfLastCharIsALetter(txt);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${String(result)}, expected ${String(expected)}`,
    );
  }
}
