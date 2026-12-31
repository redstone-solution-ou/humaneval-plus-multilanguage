/**
 * Returns true if the given number is the product of exactly 3 prime numbers
 * (not necessarily distinct), and false otherwise.
 *
 * `a` is an integer less than 100. It can be zero or negative, and the result
 * is then false.
 *
 * @example
 * isMultiplyPrime(30); // => true, because 30 = 2 * 3 * 5
 *
 * @param {number} a - an integer less than 100
 * @returns {boolean} whether `a` is the product of 3 prime numbers
 */
export function isMultiplyPrime(a) {
  if (a < 2) {
    return false;
  }
  let rest = a;
  let count = 0;
  for (let p = 2; p * p <= rest; p++) {
    while (rest % p === 0) {
      rest /= p;
      count++;
    }
  }
  if (rest > 1) {
    count++;
  }
  return count === 3;
}
