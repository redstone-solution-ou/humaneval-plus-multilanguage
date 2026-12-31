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
 * @example
 * encode("This is a message"); // "tHKS KS C MGSSCGG"
 *
 * @param {string} message - the message to encode
 * @returns {string} the encoded message
 */
export function encode(message) {
  return message.replace(/[a-z]/gi, (letter) => {
    const lower = letter.toLowerCase();
    const swapped = letter === lower ? letter.toUpperCase() : lower;
    return "aeiou".includes(lower)
      ? String.fromCharCode(swapped.charCodeAt(0) + 2)
      : swapped;
  });
}
