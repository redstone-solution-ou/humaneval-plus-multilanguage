/**
 * Finds the largest negative integer and the smallest positive integer
 * in an array.
 *
 * Returns a pair `[a, b]`, where `a` is the largest of the negative integers
 * and `b` is the smallest of the positive integers. If there are no negative
 * or no positive integers, the corresponding element is `null`.
 *
 * @example
 * largestSmallestIntegers([2, 4, 1, 3, 5, 7]); // [null, 1]
 * largestSmallestIntegers([]); // [null, null]
 * largestSmallestIntegers([0]); // [null, null]
 *
 * @param {number[]} numbers - An array of integers.
 * @returns {[number | null, number | null]} The pair `[a, b]`.
 */
export function largestSmallestIntegers(numbers) {
  let largestNegative = null;
  let smallestPositive = null;
  for (const n of numbers) {
    if (n < 0 && (largestNegative === null || n > largestNegative)) {
      largestNegative = n;
    } else if (n > 0 && (smallestPositive === null || n < smallestPositive)) {
      smallestPositive = n;
    }
  }
  return [largestNegative, smallestPositive];
}
