function check(c: number, s: string, expected: string): void {
  const result: string = solution.decodeCyclic(s);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
