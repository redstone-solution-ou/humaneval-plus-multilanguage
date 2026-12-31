/**
 * Returns the sum of the squares of the given numbers, where each number is
 * first rounded up to the nearest integer (its ceiling).
 *
 * @param numbers - The numbers to round up, square and add.
 * @returns The sum of the squared ceilings.
 *
 * @example
 * sumSquares([1, 2, 3]); // 14
 * sumSquares([1, 4, 9]); // 98
 * sumSquares([1, 3, 5, 7]); // 84
 * sumSquares([1.4, 4.2, 0]); // 29
 * sumSquares([-2.4, 1, 1]); // 6
 */
export function sumSquares(numbers: number[]): number {
  return numbers.reduce((sum, value) => sum + Math.ceil(value) ** 2, 0);
}
