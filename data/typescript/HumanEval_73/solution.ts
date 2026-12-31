/**
 * Given an array `arr` of integers, finds the minimum number of elements that
 * need to be changed to make the array palindromic. A palindromic array is an
 * array that reads the same backwards and forwards. In one change, you can
 * change one element to any other element.
 *
 * @example
 * smallestChange([1, 2, 3, 5, 4, 7, 9, 6]); // 4
 * smallestChange([1, 2, 3, 4, 3, 2, 2]); // 1
 * smallestChange([1, 2, 3, 2, 1]); // 0
 */
export function smallestChange(arr: readonly number[]): number {
  let changes = 0;
  for (let i = 0, j = arr.length - 1; i < j; i++, j--) {
    if (arr[i] !== arr[j]) {
      changes++;
    }
  }
  return changes;
}
