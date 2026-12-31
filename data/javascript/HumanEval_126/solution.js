/**
 * Given an array of numbers, returns whether they are sorted in ascending
 * order. If the array has more than 1 duplicate of the same number, returns
 * false. Assume no negative numbers and only integers.
 *
 * @example
 * isSorted([5]); // => true
 * isSorted([1, 2, 3, 4, 5]); // => true
 * isSorted([1, 3, 2, 4, 5]); // => false
 * isSorted([1, 2, 3, 4, 5, 6]); // => true
 * isSorted([1, 2, 3, 4, 5, 6, 7]); // => true
 * isSorted([1, 3, 2, 4, 5, 6, 7]); // => false
 * isSorted([1, 2, 2, 3, 3, 4]); // => true
 * isSorted([1, 2, 2, 2, 3, 4]); // => false
 *
 * @param {number[]} numbers
 * @returns {boolean}
 */
export function isSorted(numbers) {
  for (let i = 1; i < numbers.length; i++) {
    if (numbers[i] < numbers[i - 1]) {
      return false;
    }
    // In a sorted array, equal numbers are adjacent.
    if (i >= 2 && numbers[i] === numbers[i - 2]) {
      return false;
    }
  }
  return true;
}
