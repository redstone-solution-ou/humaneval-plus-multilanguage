/**
 * Encodes a message: swaps the case of every letter, and replaces every vowel
 * with the letter that appears 2 places after that vowel in the English
 * alphabet.
 *
 * Assume that the message contains only letters and spaces. Spaces are left
 * unchanged.
 *
 * @example
 * encode("test"); // "TGST"
 *
 * @example
 * encode("This is a message"); // "tHKS KS C MGSSCGG"
 */
export function encode(message: string): string {
  let result = "";
  for (const ch of message) {
    const lower = ch.toLowerCase();
    const swapped = ch === lower ? ch.toUpperCase() : lower;
    result += "aeiouAEIOU".includes(swapped)
      ? String.fromCharCode(swapped.charCodeAt(0) + 2)
      : swapped;
  }
  return result;
}
