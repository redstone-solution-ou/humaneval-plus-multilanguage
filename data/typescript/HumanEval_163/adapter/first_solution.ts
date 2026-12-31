/**
 * Given two positive integers `a` and `b`, returns the even digits between
 * `a` and `b` (inclusive), in ascending order.
 *
 * The bounds may be given in either order.
 *
 * @example
 * generateIntegers(2, 8); // => [2, 4, 6, 8]
 * generateIntegers(8, 2); // => [2, 4, 6, 8]
 * generateIntegers(10, 14); // => []
 */
export function generateIntegers(a: number, b: number): number[] {
  const low = Math.min(a, b);
  const high = Math.max(a, b);
  return [2, 4, 6, 8].filter((digit) => low <= digit && digit <= high);
}
