function check(
  c: number,
  interval1: solution.Interval,
  interval2: solution.Interval,
  expected: string,
): void {
  const result: string = solution.intersection(interval1, interval2);
  if (result !== expected) {
    throw new Error(
      `case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`,
    );
  }
}
