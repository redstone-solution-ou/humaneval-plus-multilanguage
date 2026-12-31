/**
 * We have an array `arr` of N integers `arr[0], arr[1], ..., arr[N - 1]`. The
 * numbers in the array will be randomly ordered. Your task is to determine if
 * it is possible to get an array sorted in non-decreasing order by performing
 * the following operation on the given array:
 *
 * You are allowed to perform the right shift operation any number of times.
 *
 * One right shift operation means shifting all elements of the array by one
 * position in the right direction. The last element of the array will be moved
 * to the starting position in the array, i.e. index 0.
 *
 * If it is possible to obtain the sorted array by performing the above
 * operation, return `true`; otherwise return `false`.
 * If the given array is empty, return `true`.
 *
 * Note: The given array is guaranteed to have unique elements.
 *
 * @example
 * moveOneBall([3, 4, 5, 1, 2]); // => true
 * // Explanation: By performing 2 right shift operations, non-decreasing order
 * // can be achieved for the given array.
 *
 * @example
 * moveOneBall([3, 5, 4, 1, 2]); // => false
 * // Explanation: It is not possible to get non-decreasing order for the given
 * // array by performing any number of right shift operations.
 */
export function moveOneBall(arr: number[]): boolean {
  // A rotation of a sorted array has at most one descent, counted cyclically.
  let descents = 0;
  for (let i = 0; i < arr.length; i++) {
    if (arr[i]! > arr[(i + 1) % arr.length]!) {
      descents++;
    }
  }
  return descents <= 1;
}
