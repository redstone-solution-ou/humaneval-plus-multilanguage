/**
 * Determines whether it is possible to exchange elements between two arrays of
 * integers so that `lst1` contains only even numbers.
 *
 * There is no limit on the number of elements exchanged between `lst1` and
 * `lst2`. Returns "YES" if an exchange can make every element of `lst1` even,
 * and "NO" otherwise.
 *
 * Both input arrays are assumed to be non-empty.
 *
 * @example
 * exchange([1, 2, 3, 4], [1, 2, 3, 4]); // => "YES"
 * exchange([1, 2, 3, 4], [1, 5, 3, 4]); // => "NO"
 *
 * @param {number[]} lst1 - The array that must end up with only even numbers.
 * @param {number[]} lst2 - The array to exchange elements with.
 * @returns {string} "YES" or "NO".
 */
export function exchange(lst1, lst2) {
  const oddsInFirst = lst1.filter((x) => x % 2 !== 0).length;
  const evensInSecond = lst2.filter((x) => x % 2 === 0).length;
  return evensInSecond >= oddsInFirst ? "YES" : "NO";
}
