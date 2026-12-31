/**
 * Returns the given integers in "strange" order.
 *
 * Strange sorting starts with the minimum value, then takes the maximum of the
 * remaining integers, then the minimum, and so on. The input array is not
 * modified.
 *
 * @example
 * strangeSortList([1, 2, 3, 4]); // [1, 4, 2, 3]
 * strangeSortList([5, 5, 5, 5]); // [5, 5, 5, 5]
 * strangeSortList([]); // []
 */
export function strangeSortList(numbers: readonly number[]): number[] {
  const sorted = [...numbers].sort((a, b) => a - b);
  const result: number[] = [];
  let low = 0;
  let high = sorted.length - 1;
  while (low <= high) {
    result.push(sorted[low]!);
    low++;
    if (low <= high) {
      result.push(sorted[high]!);
      high--;
    }
  }
  return result;
}
