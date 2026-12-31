/**
 * For a given integer n (n >= 2), find the largest number that divides n
 * evenly and is smaller than n.
 *
 * @param {number} n
 * @returns {number}
 *
 * @example
 * largestDivisor(15); // 5
 */
export function largestDivisor(n) {
  // The largest proper divisor is n divided by its smallest prime factor.
  for (let i = 2; i * i <= n; i++) {
    if (n % i === 0) {
      return n / i;
    }
  }
  return 1;
}
