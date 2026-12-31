/**
 * Returns the largest prime factor of `n`.
 *
 * Assume that `n` is an integer greater than 1 and is not a prime.
 *
 * @param {number} n - The composite integer to factor.
 * @returns {number} The largest prime factor of `n`.
 *
 * @example
 * largestPrimeFactor(13195); // 29
 *
 * @example
 * largestPrimeFactor(2048); // 2
 */
export function largestPrimeFactor(n) {
  let remaining = n;
  let largest = 1;
  for (let factor = 2; factor * factor <= remaining; factor++) {
    while (remaining % factor === 0) {
      largest = factor;
      remaining /= factor;
    }
  }
  // What is left, if greater than 1, is a prime at least as large as any factor found.
  return remaining > 1 ? remaining : largest;
}
