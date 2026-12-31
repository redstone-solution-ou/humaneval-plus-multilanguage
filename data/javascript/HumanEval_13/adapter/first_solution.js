/**
 * Returns the greatest common divisor of two integers `a` and `b`.
 *
 * @param {number} a
 * @param {number} b
 * @returns {number}
 *
 * @example
 * greatestCommonDivisor(3, 5); // => 1
 *
 * @example
 * greatestCommonDivisor(25, 15); // => 5
 */
export function greatestCommonDivisor(a, b) {
  let x = Math.abs(a);
  let y = Math.abs(b);
  while (y !== 0) {
    [x, y] = [y, x % y];
  }
  return x;
}
