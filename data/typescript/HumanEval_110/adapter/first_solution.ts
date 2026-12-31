/**
 * Determines whether it is possible to exchange elements between two arrays of
 * integers so that `lst1` contains only even numbers.
 *
 * There is no limit on the number of elements exchanged between `lst1` and
 * `lst2`. The input arrays are assumed to be non-empty.
 *
 * @example
 * exchange([1, 2, 3, 4], [1, 2, 3, 4]); // => "YES"
 *
 * @example
 * exchange([1, 2, 3, 4], [1, 5, 3, 4]); // => "NO"
 *
 * @param lst1 - The array that must end up with only even numbers.
 * @param lst2 - The array to exchange elements with.
 * @returns `"YES"` if all the elements of `lst1` can be made even by exchanging
 * elements with `lst2`, otherwise `"NO"`.
 */
export function exchange(lst1: readonly number[], lst2: readonly number[]): "YES" | "NO" {
  const oddsToReplace = lst1.filter((x) => x % 2 !== 0).length;
  const evensAvailable = lst2.filter((x) => x % 2 === 0).length;
  return evensAvailable >= oddsToReplace ? "YES" : "NO";
}
