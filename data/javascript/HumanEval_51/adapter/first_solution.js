/**
 * Returns the given string without its vowels (a, e, i, o, u, in lower or upper case).
 *
 * @example
 * removeVowels(""); // ""
 * removeVowels("abcdef\nghijklm"); // "bcdf\nghjklm"
 * removeVowels("abcdef"); // "bcdf"
 * removeVowels("aaaaa"); // ""
 * removeVowels("aaBAA"); // "B"
 * removeVowels("zbcd"); // "zbcd"
 *
 * @param {string} text
 * @returns {string}
 */
export function removeVowels(text) {
  return text.replace(/[aeiouAEIOU]/g, "");
}
