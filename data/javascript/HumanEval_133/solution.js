/**
 * Rounds each number in the given array up to the nearest integer (ceiling),
 * then returns the sum of the squares of the rounded numbers.
 *
 * @example
 * sumSquares([1, 2, 3]); // 14
 * sumSquares([1, 4, 9]); // 98
 * sumSquares([1, 3, 5, 7]); // 84
 * sumSquares([1.4, 4.2, 0]); // 29
 * sumSquares([-2.4, 1, 1]); // 6
 *
 * @param {number[]} numbers - The numbers to round up and square.
 * @returns {number} The sum of the squared, rounded-up numbers.
 */
export function sumSquares(numbers) {
  return numbers.reduce((sum, x) => sum + Math.ceil(x) ** 2, 0);
}
