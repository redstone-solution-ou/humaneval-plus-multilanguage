/**
 * Filters a list of arbitrary values, and keeps only the integers, in their
 * original order.
 *
 * Integers are represented as `bigint` values. A `number` is a floating-point
 * value and is never kept, even when it has no fractional part (for example
 * `3.0`). Booleans are not integers, and integers nested inside other values
 * are not extracted.
 *
 * @example
 * filterIntegers(["a", 3.14, 5n]); // [5n]
 *
 * @example
 * filterIntegers([1n, 2n, 3n, "abc", {}, []]); // [1n, 2n, 3n]
 */
export function filterIntegers(values: readonly unknown[]): bigint[] {
  return values.filter((value): value is bigint => typeof value === "bigint");
}
