/**
 * Given an array `arr` of integers, returns the sum of the magnitudes of the
 * integers multiplied by the product of the signs of all the numbers in the
 * array, where each sign is represented by 1, -1 or 0.
 *
 * Note: returns `null` for an empty array.
 *
 * @example
 * prodSigns([1, 2, 2, -4]); // => -9
 * prodSigns([0, 1]); // => 0
 * prodSigns([]); // => null
 *
 * @param {number[]} arr - The array of integers.
 * @returns {number | null} The signed sum of magnitudes, or `null` if `arr` is empty.
 */
export function prodSigns(arr) {
  if (arr.length === 0) {
    return null;
  }
  let sum = 0;
  let negative = false;
  for (const x of arr) {
    if (x === 0) {
      return 0;
    }
    if (x < 0) {
      negative = !negative;
    }
    sum += Math.abs(x);
  }
  return negative ? -sum : sum;
}
