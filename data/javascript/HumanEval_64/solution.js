/**
 * Returns the number of vowels in a string that represents a word.
 *
 * Vowels in this case are 'a', 'e', 'i', 'o' and 'u', in lower or upper case.
 * Here, 'y' is also a vowel, but only when it is at the end of the given word.
 *
 * @example
 * vowelsCount("abcde"); // => 2
 * vowelsCount("ACEDY"); // => 3
 *
 * @param {string} s - The word to examine.
 * @returns {number} The number of vowels in the word.
 */
export function vowelsCount(s) {
  let count = 0;
  for (const ch of s) {
    if ("aeiouAEIOU".includes(ch)) {
      count += 1;
    }
  }
  if (s.endsWith("y") || s.endsWith("Y")) {
    count += 1;
  }
  return count;
}
