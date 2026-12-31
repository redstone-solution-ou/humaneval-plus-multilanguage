/**
 * Determines whether an array can be sorted in non-decreasing order using only
 * right shift operations.
 *
 * You are given an array `arr` of N integers in random order. You may perform
 * the right shift operation on it any number of times (including zero).
 *
 * One right shift operation moves every element of the array by one position
 * to the right. The last element of the array moves to the starting position,
 * i.e. index 0.
 *
 * Return `true` if the sorted array can be obtained this way, and `false`
 * otherwise. If the given array is empty, return `true`.
 *
 * Note: the given array is guaranteed to have unique elements.
 *
 * @example
 * moveOneBall([3, 4, 5, 1, 2]); // => true
 * // By performing 2 right shift operations, non-decreasing order can be
 * // achieved for the given array.
 *
 * @example
 * moveOneBall([3, 5, 4, 1, 2]); // => false
 * // It is not possible to get non-decreasing order for the given array by
 * // performing any number of right shift operations.
 *
 * @param {number[]} arr - The array of unique integers.
 * @returns {boolean} Whether right shifts alone can sort the array.
 */
export function moveOneBall(arr) {
  // A rotation of a sorted array has at most one descent, counted circularly.
  let descents = 0;
  for (let i = 0; i < arr.length; i++) {
    if (arr[i] > arr[(i + 1) % arr.length]) {
      descents++;
    }
  }
  return descents <= 1;
}
