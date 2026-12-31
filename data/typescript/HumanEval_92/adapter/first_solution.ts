/**
 * Takes 3 numbers. Returns `true` if one of the numbers is equal to the sum of
 * the other two, and all numbers are integers. Returns `false` in any other case.
 *
 * Integers are passed as `bigint` values. A `number` is a floating-point value
 * and never counts as an integer, even when it has no fractional part
 * (for example `3.0`).
 *
 * @example
 * anyInt(5n, 2n, 7n); // true
 *
 * @example
 * anyInt(3n, 2n, 2n); // false
 *
 * @example
 * anyInt(3n, -2n, 1n); // true
 *
 * @example
 * anyInt(3.6, -2.2, 2n); // false
 */
export function anyInt(x: number | bigint, y: number | bigint, z: number | bigint): boolean {
  if (typeof x !== "bigint" || typeof y !== "bigint" || typeof z !== "bigint") {
    return false;
  }
  return x + y === z || x + z === y || y + z === x;
}
