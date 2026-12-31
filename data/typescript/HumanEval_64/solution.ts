/**
 * Returns the number of vowels in the given word.
 *
 * The vowels are 'a', 'e', 'i', 'o' and 'u', in lower or upper case.
 * The letter 'y' (or 'Y') is also a vowel, but only when it is at the end
 * of the word.
 *
 * @example
 * vowelsCount("abcde"); // 2
 * vowelsCount("ACEDY"); // 3
 *
 * @param s - The word to examine.
 * @returns The number of vowels in `s`.
 */
export function vowelsCount(s: string): number {
  let count = 0;
  for (const ch of s) {
    if ("aeiouAEIOU".includes(ch)) {
      count++;
    }
  }
  if (s.endsWith("y") || s.endsWith("Y")) {
    count++;
  }
  return count;
}
