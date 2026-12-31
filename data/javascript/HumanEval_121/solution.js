/**
 * Given a non-empty array of integers, returns the sum of all of the odd
 * elements that are at even indices (0-based).
 *
 * @example
 * solution([5, 8, 7, 1]); // => 12
 * solution([3, 3, 3, 3, 3]); // => 9
 * solution([30, 13, 24, 321]); // => 0
 *
 * @param {number[]} lst - a non-empty array of integers
 * @returns {number} the sum of the odd elements at even indices
 */
export function solution(lst) {
  let sum = 0;
  for (let i = 0; i < lst.length; i += 2) {
    // In JavaScript, -3 % 2 is -1, so compare with 0 rather than 1.
    if (lst[i] % 2 !== 0) {
      sum += lst[i];
    }
  }
  return sum;
}
