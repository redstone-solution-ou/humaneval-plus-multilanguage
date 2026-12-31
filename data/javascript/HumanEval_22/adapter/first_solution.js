/**
 * Filters an array of arbitrary values, keeping only the integers, in their
 * original order.
 *
 * Integers are represented as BigInt values, so they can be arbitrarily large.
 * Every value of type number is a floating-point value, not an integer, even
 * when it has no fractional part (for example 3.0). Booleans are not integers,
 * and integers nested inside arrays or objects are not extracted.
 *
 * @example
 * filterIntegers(["a", 3.14, 5n]); // [5n]
 *
 * @example
 * filterIntegers([1n, 2n, 3n, "abc", {}, []]); // [1n, 2n, 3n]
 *
 * @param {unknown[]} values
 * @returns {bigint[]}
 */
export function filterIntegers(values) {
  return values.filter((value) => typeof value === "bigint");
}
