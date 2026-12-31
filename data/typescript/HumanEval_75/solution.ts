/**
 * Returns true if the given number is the product of exactly 3 prime numbers
 * (not necessarily distinct), and false otherwise.
 *
 * The integer `a` is less than 100. It may be zero or negative, in which case
 * the result is false.
 *
 * @example
 * isMultiplyPrime(30); // true, because 30 = 2 * 3 * 5
 */
export function isMultiplyPrime(a: number): boolean {
  if (a < 2) {
    return false;
  }
  let remaining = a;
  let factorCount = 0;
  for (let p = 2; p * p <= remaining; p++) {
    while (remaining % p === 0) {
      remaining /= p;
      factorCount++;
    }
  }
  if (remaining > 1) {
    factorCount++;
  }
  return factorCount === 3;
}
