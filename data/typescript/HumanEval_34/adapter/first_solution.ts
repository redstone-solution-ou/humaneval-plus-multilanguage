/**
 * Returns the unique elements of an array, sorted in ascending order.
 *
 * All the elements of an array have the same type: numbers are sorted by value,
 * strings are sorted lexicographically (as with `<`), and `false` comes before `true`.
 * The input array is not modified.
 *
 * @example
 * unique([5, 3, 5, 2, 3, 3, 9, 0, 123]); // [0, 2, 3, 5, 9, 123]
 */
export function unique<T extends number | string | boolean>(l: readonly T[]): T[] {
  return [...new Set(l)].sort((a, b) => (a < b ? -1 : a > b ? 1 : 0));
}
