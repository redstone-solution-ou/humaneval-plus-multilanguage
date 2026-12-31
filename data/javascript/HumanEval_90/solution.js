/**
 * Returns the second smallest distinct element of an array of integers,
 * or `null` if there is no such element.
 *
 * @param {number[]} numbers - The integers to search.
 * @returns {number | null} The second smallest distinct value, or `null`.
 *
 * @example
 * nextSmallest([1, 2, 3, 4, 5]); // 2
 * nextSmallest([5, 1, 4, 3, 2]); // 2
 * nextSmallest([]); // null
 * nextSmallest([1, 1]); // null
 */
export function nextSmallest(numbers) {
  let smallest = null;
  let second = null;
  for (const n of numbers) {
    if (smallest === null || n < smallest) {
      second = smallest;
      smallest = n;
    } else if (n > smallest && (second === null || n < second)) {
      second = n;
    }
  }
  return second;
}
