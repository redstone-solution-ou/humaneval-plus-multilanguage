/**
 * Returns the greatest common divisor of two integers `a` and `b`.
 *
 * @example
 * greatestCommonDivisor(3, 5); // 1
 *
 * @example
 * greatestCommonDivisor(25, 15); // 5
 */
export function greatestCommonDivisor(a: number, b: number): number {
  let x = Math.abs(a);
  let y = Math.abs(b);
  while (y !== 0) {
    [x, y] = [y, x % y];
  }
  return x;
}
