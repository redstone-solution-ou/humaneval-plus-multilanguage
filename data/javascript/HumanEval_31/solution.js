/**
 * Returns true if the given number is prime, and false otherwise.
 *
 * @param {number} n - an integer
 * @returns {boolean} whether `n` is prime
 *
 * @example
 * isPrime(6); // false
 * isPrime(101); // true
 * isPrime(11); // true
 * isPrime(13441); // true
 * isPrime(61); // true
 * isPrime(4); // false
 * isPrime(1); // false
 */
export function isPrime(n) {
  if (n < 2) return false;
  if (n < 4) return true;
  if (n % 2 === 0 || n % 3 === 0) return false;
  for (let d = 5; d * d <= n; d += 6) {
    if (n % d === 0 || n % (d + 2) === 0) return false;
  }
  return true;
}
