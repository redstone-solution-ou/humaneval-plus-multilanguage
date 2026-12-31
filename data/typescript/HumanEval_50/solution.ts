/**
 * Returns the encoded string, made by shifting every character by 5 in the
 * alphabet.
 *
 * A character is a Unicode code point. Each one is mapped to a letter from
 * "a" to "z": its offset from "a", plus 5, is wrapped into the range 0..25
 * (modulo 26, never negative).
 */
export function encodeShift(s: string): string {
  const a = 97;
  return Array.from(s, (ch) => {
    const offset = (ch.codePointAt(0)! + 5 - a) % 26;
    return String.fromCodePoint(((offset + 26) % 26) + a);
  }).join("");
}

/**
 * Takes a string encoded with `encodeShift` and returns the decoded string.
 *
 * A character is a Unicode code point, not a byte or a UTF-16 code unit.
 * The input can contain any character, including non-ASCII ones. Every
 * character is mapped to exactly one letter from "a" to "z" with the reverse
 * shift: its offset from "a", minus 5, is wrapped into the range 0..25
 * (modulo 26, never negative).
 *
 * @example
 * decodeShift("clknfxdnox"); // "xgfiasyijs"
 * decodeShift("tantywccpjkimslotpzs"); // "oviotrxxkefdhngjokun"
 * decodeShift("\u00e9"); // "b"
 */
export function decodeShift(s: string): string {
  const a = 97;
  return Array.from(s, (ch) => {
    const offset = (ch.codePointAt(0)! - 5 - a) % 26;
    return String.fromCodePoint(((offset + 26) % 26) + a);
  }).join("");
}
