const DIGIT_NAMES: readonly string[] = [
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
 * Given an array of integers, sorts the integers that are between 1 and 9 inclusive,
 * reverses the resulting array, and then replaces each digit by its corresponding name from
 * "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
 *
 * Any number outside the range 1 to 9 is ignored. If the array is empty, returns an
 * empty array. The input array is not modified.
 *
 * @example
 * byLength([2, 1, 1, 4, 5, 8, 2, 3]);
 * // keep 1 to 9 and sort -> [1, 1, 2, 2, 3, 4, 5, 8]
 * // reverse              -> [8, 5, 4, 3, 2, 2, 1, 1]
 * // returns ["Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"]
 *
 * @example
 * byLength([]); // returns []
 *
 * @example
 * // Strange numbers are ignored:
 * byLength([1, -1, 55]); // returns ["One"]
 *
 * @param arr - The integers to process.
 * @returns The names of the digits, from the largest digit to the smallest.
 */
export function byLength(arr: readonly number[]): string[] {
  return arr
    .filter((n) => n >= 1 && n <= 9)
    .sort((a, b) => b - a)
    .map((n) => DIGIT_NAMES[n - 1]!);
}
