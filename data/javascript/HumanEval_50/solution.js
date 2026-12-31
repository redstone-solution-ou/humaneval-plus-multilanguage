/**
 * Returns the string encoded by shifting every character by 5 in the alphabet.
 *
 * Each character is a Unicode code point, not a byte or a UTF-16 unit. A code
 * point `p` becomes the lowercase letter at the 0-based alphabet position
 * `(p + 5 - 97) mod 26`, where 97 is the code point of "a" and the result of
 * `mod` is always in the range 0 to 25.
 *
 * @param {string} s
 * @returns {string}
 */
function encodeShift(s) {
  return Array.from(s, (ch) => {
    const offset = (ch.codePointAt(0) + 5 - 97) % 26;
    return String.fromCodePoint(((offset + 26) % 26) + 97);
  }).join("");
}

/**
 * Takes as input a string encoded with the encodeShift function. Returns the
 * decoded string.
 *
 * Each character is a Unicode code point, not a byte or a UTF-16 unit. The
 * shift applies to every character, including those that are not lowercase
 * letters: a code point `p` becomes the lowercase letter at the 0-based
 * alphabet position `(p - 5 - 97) mod 26`, where 97 is the code point of "a"
 * and the result of `mod` is always in the range 0 to 25. The result thus has
 * exactly one letter from "a" to "z" for each code point of the input.
 *
 * @example
 * decodeShift("clknfxdnox"); // "xgfiasyijs"
 * decodeShift("tantywccpjkimslotpzs"); // "oviotrxxkefdhngjokun"
 * decodeShift("\u00e9 \u{1f600}"); // "biw"
 *
 * @param {string} s
 * @returns {string}
 */
export function decodeShift(s) {
  return Array.from(s, (ch) => {
    const offset = (ch.codePointAt(0) - 5 - 97) % 26;
    return String.fromCodePoint(((offset + 26) % 26) + 97);
  }).join("");
}
