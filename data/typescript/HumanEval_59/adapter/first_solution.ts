/**
 * Returns the largest prime factor of `n`.
 *
 * Assume that `n` is an integer greater than 1 and is not a prime.
 *
 * @example
 * largestPrimeFactor(13195); // 29
 *
 * @example
 * largestPrimeFactor(2048); // 2
 */
export function largestPrimeFactor(n: number): number {
  let remaining = n;
  let largest = 1;
  for (let factor = 2; factor * factor <= remaining; factor++) {
    while (remaining % factor === 0) {
      largest = factor;
      remaining /= factor;
    }
  }
  return remaining > 1 ? remaining : largest;
}
