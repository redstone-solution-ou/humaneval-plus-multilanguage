/**
 * For a given number `n`, finds the largest number that divides `n` evenly
 * and is smaller than `n`.
 *
 * @param n - An integer greater than 1.
 * @returns The largest divisor of `n` that is smaller than `n`.
 *
 * @example
 * largestDivisor(15); // 5
 */
export function largestDivisor(n: number): number {
  // The largest proper divisor is n divided by its smallest prime factor.
  for (let factor = 2; factor * factor <= n; factor++) {
    if (n % factor === 0) {
      return n / factor;
    }
  }
  return 1;
}
