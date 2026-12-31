/**
 * Evaluates whether the integer `n` can be written as the sum of exactly
 * 4 positive even numbers.
 *
 * @example
 * isEqualToSumEven(4); // false
 * isEqualToSumEven(6); // false
 * isEqualToSumEven(8); // true
 */
export function isEqualToSumEven(n: number): boolean {
  // The smallest such sum is 2 + 2 + 2 + 2 = 8, and any larger even number
  // is reached by increasing one of the terms.
  return n >= 8 && n % 2 === 0;
}
