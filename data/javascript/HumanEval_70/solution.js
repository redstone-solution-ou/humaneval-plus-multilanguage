/**
 * Given an array of integers, return the array in strange order.
 *
 * Strange sorting is when you start with the minimum value, then the maximum
 * of the remaining integers, then the minimum of the remaining ones, and so on.
 *
 * @example
 * strangeSortList([1, 2, 3, 4]); // => [1, 4, 2, 3]
 * strangeSortList([5, 5, 5, 5]); // => [5, 5, 5, 5]
 * strangeSortList([]); // => []
 *
 * @param {number[]} lst - The integers to sort.
 * @returns {number[]} The integers in strange order.
 */
export function strangeSortList(lst) {
  const sorted = [...lst].sort((a, b) => a - b);
  const result = [];
  let low = 0;
  let high = sorted.length - 1;
  while (low <= high) {
    result.push(sorted[low]);
    low += 1;
    if (low <= high) {
      result.push(sorted[high]);
      high -= 1;
    }
  }
  return result;
}
