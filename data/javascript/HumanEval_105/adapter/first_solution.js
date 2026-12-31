const DIGIT_NAMES = [
  "One",
  "Two",
  "Three",
  "Four",
  "Five",
  "Six",
  "Seven",
  "Eight",
  "Nine",
];

/**
 * Given an array of integers, keep only the integers between 1 and 9 inclusive,
 * sort them, reverse the resulting array, and then replace each digit by its
 * corresponding name from "One", "Two", "Three", "Four", "Five", "Six",
 * "Seven", "Eight", "Nine".
 *
 * Any other number in the array is ignored. If the array is empty, return an
 * empty array. The input array is not modified.
 *
 * @example
 * // sorted:   [1, 1, 2, 2, 3, 4, 5, 8]
 * // reversed: [8, 5, 4, 3, 2, 2, 1, 1]
 * byLength([2, 1, 1, 4, 5, 8, 2, 3]);
 * // => ["Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"]
 *
 * @example
 * byLength([]); // => []
 *
 * @example
 * // -1 and 55 are ignored
 * byLength([1, -1, 55]); // => ["One"]
 *
 * @param {number[]} arr - an array of integers
 * @returns {string[]} the names of the digits, from the largest to the smallest
 */
export function byLength(arr) {
  return arr
    .filter((n) => n >= 1 && n <= 9)
    .sort((a, b) => b - a)
    .map((n) => DIGIT_NAMES[n - 1]);
}
