/**
 * Returns true if the given integer is prime, and false otherwise.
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
export function isPrime(n: number): boolean {
  if (n < 2) {
    return false;
  }
  if (n % 2 === 0) {
    return n === 2;
  }
  for (let d = 3; d * d <= n; d += 2) {
    if (n % d === 0) {
      return false;
    }
  }
  return true;
}
