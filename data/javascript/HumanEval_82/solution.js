/**
 * Checks whether the length of a string is a prime number.
 *
 * The length is the number of Unicode code points in the string, so a
 * character outside the Basic Multilingual Plane counts as one.
 *
 * @param {string} string - The string to check.
 * @returns {boolean} `true` if the length is a prime number, `false` otherwise.
 *
 * @example
 * primeLength("Hello"); // true
 * primeLength("abcdcba"); // true
 * primeLength("kittens"); // true
 * primeLength("orange"); // false
 */
export function primeLength(string) {
  const length = [...string].length;
  if (length < 2) {
    return false;
  }
  for (let divisor = 2; divisor * divisor <= length; divisor++) {
    if (length % divisor === 0) {
      return false;
    }
  }
  return true;
}
