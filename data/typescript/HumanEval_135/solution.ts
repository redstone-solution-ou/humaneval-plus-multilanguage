/**
 * Returns the largest index of an element that is not greater than or equal to
 * the element immediately preceding it, or -1 if no such element exists.
 *
 * The given array does not contain duplicate values.
 *
 * @example
 * canArrange([1, 2, 4, 3, 5]); // 3
 * canArrange([1, 2, 3]); // -1
 */
export function canArrange(arr: readonly number[]): number {
  for (let i = arr.length - 1; i > 0; i--) {
    if (arr[i]! < arr[i - 1]!) {
      return i;
    }
  }
  return -1;
}
