/**
 * Removes the strings of odd length from a list of strings and returns the
 * remaining strings in sorted order.
 *
 * The result is sorted by ascending string length. Strings of the same length
 * are sorted alphabetically (in the order of the `<` operator on strings, not
 * in a locale-specific order). The input may contain duplicates, and they are
 * kept in the result. The input array is not modified.
 *
 * @example
 * sortedListSum(["aa", "a", "aaa"]); // => ["aa"]
 *
 * @example
 * sortedListSum(["ab", "a", "aaa", "cd"]); // => ["ab", "cd"]
 *
 * @param {string[]} lst - The strings to filter and sort.
 * @returns {string[]} The strings of even length, in sorted order.
 */
export function sortedListSum(lst) {
  return lst
    .filter((word) => word.length % 2 === 0)
    .sort((a, b) => {
      if (a.length !== b.length) {
        return a.length - b.length;
      }
      if (a < b) {
        return -1;
      }
      return a > b ? 1 : 0;
    });
}
