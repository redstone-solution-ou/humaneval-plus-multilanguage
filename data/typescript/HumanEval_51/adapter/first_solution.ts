/**
 * Returns `text` with all vowels (`a`, `e`, `i`, `o`, `u`, in either case) removed.
 *
 * @example
 * removeVowels(""); // ""
 * removeVowels("abcdef\nghijklm"); // "bcdf\nghjklm"
 * removeVowels("abcdef"); // "bcdf"
 * removeVowels("aaaaa"); // ""
 * removeVowels("aaBAA"); // "B"
 * removeVowels("zbcd"); // "zbcd"
 */
export function removeVowels(text: string): string {
  return text.replace(/[aeiouAEIOU]/g, "");
}
