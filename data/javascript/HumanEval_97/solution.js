/**
 * Returns the product of the unit digits of two integers.
 *
 * The sign of the integers is ignored: the unit digit of -15 is 5.
 * Assume the input is always valid.
 *
 * @example
 * multiply(148, 412); // 16
 * multiply(19, 28); // 72
 * multiply(2020, 1851); // 0
 * multiply(14, -15); // 20
 *
 * @param {number} a - an integer
 * @param {number} b - an integer
 * @returns {number} the product of the unit digits of a and b
 */
export function multiply(a, b) {
  return (Math.abs(a) % 10) * (Math.abs(b) % 10);
}
