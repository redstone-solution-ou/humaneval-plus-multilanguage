function check(c: number, eaten: number, need: number, remaining: number, expected: [number, number]): void {
  const result = solution.eat(eaten, need, remaining);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!ok) {
    throw new Error(`case ${c}: got ${JSON.stringify(result)}, expected ${JSON.stringify(expected)}`);
  }
}
