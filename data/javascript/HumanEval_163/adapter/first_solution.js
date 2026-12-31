/**
 * Given two positive integers a and b, returns the even digits between a
 * and b (inclusive), in ascending order.
 *
 * @example
 * generateIntegers(2, 8); // => [2, 4, 6, 8]
 * generateIntegers(8, 2); // => [2, 4, 6, 8]
 * generateIntegers(10, 14); // => []
 *
 * @param {number} a - a positive integer
 * @param {number} b - a positive integer
 * @returns {number[]} the even digits between a and b, in ascending order
 */
export function generateIntegers(a, b) {
  const low = Math.min(a, b);
  const high = Math.max(a, b);
  return [2, 4, 6, 8].filter((digit) => low <= digit && digit <= high);
}
