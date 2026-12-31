function check(c: number, n: number, m: number, expected: string | number): void {
  const result: string | number = solution.roundedAvg(n, m);
  if (result !== expected) {
    throw new Error(
      `case ${c}: roundedAvg(${n}, ${m}) returned ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
