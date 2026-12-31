function isPrime(n) {
  if (n < 2) return false;
  if (n < 4) return true;
  if (n % 2 === 0 || n % 3 === 0) return false;
  for (let d = 5; d * d <= n; d += 6) {
    if (n % d === 0 || n % (d + 2) === 0) return false;
  }
  return true;
}

/**
 * Finds the largest prime in an array of integers and returns the sum of its
 * decimal digits.
 *
 * The array contains at least one prime. Its values are safe integers and may
 * be zero or negative.
 *
 * @param {number[]} numbers - The integers to search.
 * @returns {number} The sum of the digits of the largest prime.
 *
 * @example
 * largestPrimeDigitSum([0, 3, 2, 1, 3, 5, 7, 4, 5, 5, 5, 2, 181, 32, 4, 32, 3, 2, 32, 324, 4, 3]); // 10
 * largestPrimeDigitSum([1, 0, 1, 8, 2, 4597, 2, 1, 3, 40, 1, 2, 1, 2, 4, 2, 5, 1]); // 25
 * largestPrimeDigitSum([1, 3, 1, 32, 5107, 34, 83278, 109, 163, 23, 2323, 32, 30, 1, 9, 3]); // 13
 * largestPrimeDigitSum([0, 724, 32, 71, 99, 32, 6, 0, 5, 91, 83, 0, 5, 6]); // 11
 * largestPrimeDigitSum([0, 81, 12, 3, 1, 21]); // 3
 * largestPrimeDigitSum([0, 8, 1, 2, 1, 7]); // 7
 */
export function largestPrimeDigitSum(numbers) {
  let largest = 0;
  for (const n of numbers) {
    if (n > largest && isPrime(n)) largest = n;
  }
  let sum = 0;
  for (const digit of String(largest)) {
    sum += Number(digit);
  }
  return sum;
}
