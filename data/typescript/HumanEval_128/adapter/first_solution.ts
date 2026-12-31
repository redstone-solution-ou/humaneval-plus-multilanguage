/**
 * Returns the sum of the magnitudes of the integers in `arr`, multiplied by
 * the product of the signs of all the numbers in the array, where each sign is
 * represented by 1, -1 or 0.
 *
 * Returns `null` if `arr` is empty.
 *
 * @example
 * prodSigns([1, 2, 2, -4]); // -9
 * prodSigns([0, 1]); // 0
 * prodSigns([]); // null
 */
export function prodSigns(arr: number[]): number | null {
  if (arr.length === 0) {
    return null;
  }
  let sum = 0;
  let sign = 1;
  for (const value of arr) {
    if (value === 0) {
      return 0;
    }
    if (value < 0) {
      sign = -sign;
    }
    sum += Math.abs(value);
  }
  return sign * sum;
}
