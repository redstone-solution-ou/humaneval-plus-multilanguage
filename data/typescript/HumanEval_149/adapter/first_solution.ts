/**
 * Removes the strings of odd length from `lst` and returns the remaining
 * strings in sorted order.
 *
 * The strings are sorted by length, in ascending order. Strings of the same
 * length are sorted alphabetically, by character code (so uppercase letters
 * come before lowercase letters, as with the `<` operator on strings).
 *
 * The input is always an array of strings, never an array of numbers, and it
 * may contain duplicates, which are kept in the result.
 *
 * @param lst - The strings to filter and sort.
 * @returns The strings of even length, in sorted order.
 *
 * @example
 * sortedListSum(["aa", "a", "aaa"]); // => ["aa"]
 *
 * @example
 * sortedListSum(["ab", "a", "aaa", "cd"]); // => ["ab", "cd"]
 */
export function sortedListSum(lst: string[]): string[] {
  return lst
    .filter((word) => word.length % 2 === 0)
    .sort((a, b) => {
      if (a.length !== b.length) {
        return a.length - b.length;
      }
      return a < b ? -1 : a > b ? 1 : 0;
    });
}
