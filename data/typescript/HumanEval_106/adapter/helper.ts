function check(c: number, n: number, expected: bigint[]): void {
  const show = (value: unknown): string => {
    if (Array.isArray(value)) {
      return `[${value.map(show).join(", ")}]`;
    }
    return typeof value === "bigint" ? `${value}n` : String(value);
  };
  const result = solution.f(n);
  const equal =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((value, i) => result[i] === value);
  if (!equal) {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
