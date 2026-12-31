/**
 * Returns the prime factors of the given integer, ordered from smallest to largest.
 *
 * Each factor is listed as many times as it appears in the factorization,
 * so the product of all the returned factors equals the input number.
 *
 * @example
 * factorize(8); // [2, 2, 2]
 *
 * @example
 * factorize(25); // [5, 5]
 *
 * @example
 * factorize(70); // [2, 5, 7]
 *
 * @param {number} n - The integer to factorize.
 * @returns {number[]} The prime factors of `n` in ascending order.
 */
export function factorize(n) {
  const factors = [];
  let remaining = n;
  for (let divisor = 2; divisor * divisor <= remaining; divisor += divisor === 2 ? 1 : 2) {
    while (remaining % divisor === 0) {
      factors.push(divisor);
      remaining /= divisor;
    }
  }
  if (remaining > 1) {
    factors.push(remaining);
  }
  return factors;
}
