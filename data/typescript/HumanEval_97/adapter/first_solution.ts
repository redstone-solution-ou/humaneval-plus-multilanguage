/**
 * Returns the product of the unit digits of two integers.
 *
 * The unit digit of a negative integer is the last digit of its absolute
 * value, so the unit digit of -15 is 5. The input is always valid: both
 * arguments are safe integers.
 *
 * @example
 * multiply(148, 412); // 16
 * multiply(19, 28); // 72
 * multiply(2020, 1851); // 0
 * multiply(14, -15); // 20
 */
export function multiply(a: number, b: number): number {
  return (Math.abs(a) % 10) * (Math.abs(b) % 10);
}
