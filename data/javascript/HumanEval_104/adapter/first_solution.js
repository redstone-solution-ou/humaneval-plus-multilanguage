/**
 * Given an array of positive integers `x`, returns a sorted array of all
 * elements that do not contain any even digit.
 *
 * Note: the returned array is sorted in increasing numeric order.
 *
 * @example
 * uniqueDigits([15, 33, 1422, 1]); // => [1, 15, 33]
 *
 * @example
 * uniqueDigits([152, 323, 1422, 10]); // => []
 *
 * @param {number[]} x - positive integers
 * @returns {number[]} the elements without even digits, in increasing order
 */
export function uniqueDigits(x) {
  return x.filter((n) => !/[02468]/.test(String(n))).sort((a, b) => a - b);
}
