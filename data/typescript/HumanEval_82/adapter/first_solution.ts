function isPrime(n: number): boolean {
  if (n < 2) {
    return false;
  }
  for (let divisor = 2; divisor * divisor <= n; divisor++) {
    if (n % divisor === 0) {
      return false;
    }
  }
  return true;
}

/**
 * Returns `true` if the length of the string is a prime number,
 * and `false` otherwise.
 *
 * The length is the number of Unicode code points in the string.
 *
 * @example
 * primeLength("Hello"); // true
 * primeLength("abcdcba"); // true
 * primeLength("kittens"); // true
 * primeLength("orange"); // false
 */
export function primeLength(text: string): boolean {
  return isPrime(Array.from(text).length);
}
