const VOWELS = "aeiouAEIOU";

function isVowel(letter: string): boolean {
  return VOWELS.includes(letter);
}

/**
 * Finds the vowel closest to the right end of `word` that stands directly
 * between two consonants. Matching is case sensitive: the vowel is returned
 * exactly as it appears in the word.
 *
 * Vowels at the beginning and at the end of the word do not count. Returns the
 * empty string if no vowel meets the condition.
 *
 * You may assume that `word` contains English letters only.
 *
 * @example
 * getClosestVowel("yogurt"); // "u"
 * getClosestVowel("FULL"); // "U"
 * getClosestVowel("quick"); // ""
 * getClosestVowel("ab"); // ""
 */
export function getClosestVowel(word: string): string {
  for (let i = word.length - 2; i > 0; i--) {
    const letter = word.charAt(i);
    if (
      isVowel(letter) &&
      !isVowel(word.charAt(i - 1)) &&
      !isVowel(word.charAt(i + 1))
    ) {
      return letter;
    }
  }
  return "";
}
