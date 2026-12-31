const VOWELS = new Set("aeiouAEIOU");

/**
 * Finds the vowel closest to the right end of the word that stands directly
 * between two consonants (case sensitive).
 *
 * Vowels at the beginning and at the end of the word don't count. Returns an
 * empty string if no vowel meets the condition above.
 *
 * You may assume that the given string contains English letters only.
 *
 * @example
 * getClosestVowel("yogurt"); // "u"
 * getClosestVowel("FULL"); // "U"
 * getClosestVowel("quick"); // ""
 * getClosestVowel("ab"); // ""
 *
 * @param {string} word - The word to search.
 * @returns {string} The vowel that was found, or an empty string.
 */
export function getClosestVowel(word) {
  for (let i = word.length - 2; i > 0; i--) {
    if (VOWELS.has(word[i]) && !VOWELS.has(word[i - 1]) && !VOWELS.has(word[i + 1])) {
      return word[i];
    }
  }
  return "";
}
