/**
 * Takes 3 numbers.
 * Returns true if one of the numbers is equal to the sum of the other two, and
 * all numbers are integers.
 * Returns false in any other case.
 *
 * Integers are passed as BigInt values and floating-point numbers as number
 * values. A value of type number is never considered an integer here, even when
 * it has no fractional part (for example 3.0).
 *
 * @example
 * anyInt(5n, 2n, 7n); // => true
 *
 * @example
 * anyInt(3n, 2n, 2n); // => false
 *
 * @example
 * anyInt(3n, -2n, 1n); // => true
 *
 * @example
 * anyInt(3.6, -2.2, 2n); // => false
 *
 * @param {bigint | number} x
 * @param {bigint | number} y
 * @param {bigint | number} z
 * @returns {boolean}
 */
export function anyInt(x, y, z) {
  if ([x, y, z].some((value) => typeof value !== "bigint")) {
    return false;
  }
  return x + y === z || x + z === y || y + z === x;
}
