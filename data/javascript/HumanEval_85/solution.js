/**
 * Given a non-empty array of integers, returns the sum of the even elements
 * that are at odd indices (indices start at 0).
 *
 * @example
 * add([4, 2, 6, 7]); // => 2
 *
 * @param {number[]} lst - a non-empty array of integers
 * @returns {number} the sum of the even elements at odd indices
 */
export function add(lst) {
  let sum = 0;
  for (let i = 1; i < lst.length; i += 2) {
    if (lst[i] % 2 === 0) {
      sum += lst[i];
    }
  }
  return sum;
}
