function check(c: number, txt: string, expected: boolean): void {
  const result = solution.checkIfLastCharIsALetter(txt);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`);
  }
}
