/**
 * Returns a new array that is identical to `values` at the odd indices, while
 * its values at the even indices are the values at the even indices of
 * `values`, sorted in ascending order.
 *
 * Indices are zero-based. The input array is not modified.
 *
 * @example
 * sortEven([1, 2, 3]); // [1, 2, 3]
 *
 * @example
 * sortEven([5, 6, 3, 4]); // [3, 6, 5, 4]
 */
export function sortEven(values: number[]): number[] {
  const evens = values
    .filter((_, i) => i % 2 === 0)
    .sort((a, b) => a - b);
  return values.map((value, i) => (i % 2 === 0 ? evens[i / 2] : value));
}
