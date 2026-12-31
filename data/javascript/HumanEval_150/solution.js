function isPrime(n) {
  if (n < 2) {
    return false;
  }
  for (let d = 2; d * d <= n; d++) {
    if (n % d === 0) {
      return false;
    }
  }
  return true;
}

/**
 * Returns the value of `x` if `n` is a prime number, and the value of `y`
 * otherwise.
 *
 * @param {number} n - The integer to test for primality.
 * @param {number} x - The integer to return when `n` is prime.
 * @param {number} y - The integer to return when `n` is not prime.
 * @returns {number} `x` if `n` is prime, `y` otherwise.
 *
 * @example
 * xOrY(7, 34, 12); // => 34
 * xOrY(15, 8, 5); // => 5
 */
export function xOrY(n, x, y) {
  return isPrime(n) ? x : y;
}
