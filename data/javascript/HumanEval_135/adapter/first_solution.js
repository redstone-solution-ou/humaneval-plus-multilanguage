/**
 * Returns the largest index of an element which is not greater than or equal
 * to the element immediately preceding it. If no such element exists, returns
 * -1. The given array will not contain duplicate values.
 *
 * @example
 * canArrange([1, 2, 4, 3, 5]); // 3
 * canArrange([1, 2, 3]); // -1
 *
 * @param {number[]} arr
 * @returns {number}
 */
export function canArrange(arr) {
  for (let i = arr.length - 1; i > 0; i--) {
    if (arr[i] < arr[i - 1]) {
      return i;
    }
  }
  return -1;
}
