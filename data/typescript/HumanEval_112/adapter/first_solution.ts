/**
 * Deletes from `s` every character that also occurs in `c`, then checks
 * whether the resulting string is a palindrome.
 *
 * A string is a palindrome if it reads the same backward as forward.
 * A character is a full Unicode code point, not a UTF-16 code unit.
 *
 * @param s - The string to delete characters from.
 * @param c - The characters to delete.
 * @returns A tuple of the resulting string and `true` if that string is a
 * palindrome, `false` otherwise.
 *
 * @example
 * reverseDelete("abcde", "ae"); // ["bcd", false]
 *
 * @example
 * reverseDelete("abcdef", "b"); // ["acdef", false]
 *
 * @example
 * reverseDelete("abcdedcba", "ab"); // ["cdedc", true]
 */
export function reverseDelete(s: string, c: string): [string, boolean] {
  const deleted = new Set<string>(Array.from(c));
  const kept = Array.from(s).filter((char) => !deleted.has(char));
  const isPalindrome = kept.every(
    (char, i) => char === kept[kept.length - 1 - i],
  );
  return [kept.join(""), isPalindrome];
}
