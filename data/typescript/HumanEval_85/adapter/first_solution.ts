/**
 * Given a non-empty array of integers `lst`, returns the sum of the even
 * elements that are at odd indices (indices start at 0).
 *
 * @example
 * add([4, 2, 6, 7]); // => 2
 */
export function add(lst: readonly number[]): number {
  return lst.reduce(
    (sum, value, index) =>
      index % 2 === 1 && value % 2 === 0 ? sum + value : sum,
    0,
  );
}
