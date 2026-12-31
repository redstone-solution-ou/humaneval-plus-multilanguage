function formatValue(value: unknown): string {
  if (Array.isArray(value)) {
    return `[${value.map((item: unknown) => formatValue(item)).join(", ")}]`;
  }
  if (typeof value === "bigint") {
    return `${value}n`;
  }
  if (typeof value === "string") {
    return JSON.stringify(value);
  }
  return String(value);
}

function check(c: number, values: readonly unknown[], expected: readonly bigint[]): void {
  const result: unknown = solution.filterIntegers(values);
  const ok =
    Array.isArray(result) &&
    result.length === expected.length &&
    expected.every((item, i) => result[i] === item);
  if (!ok) {
    throw new Error(`case ${c}: got ${formatValue(result)}, expected ${formatValue(expected)}`);
  }
}
