/**
 * Encrypts a string by rotating the alphabet.
 *
 * The alphabet is rotated so that each letter shifts down by two multiplied
 * by two places, wrapping around from 'z' to 'a'. Only the lowercase letters
 * 'a' to 'z' are shifted; every other character is kept unchanged.
 *
 * @example
 * encrypt("hi"); // "lm"
 * encrypt("asdfghjkl"); // "ewhjklnop"
 * encrypt("gf"); // "kj"
 * encrypt("et"); // "ix"
 *
 * @param {string} s - The string to encrypt.
 * @returns {string} The encrypted string.
 */
export function encrypt(s) {
  const base = "a".charCodeAt(0);
  return s.replace(/[a-z]/g, (ch) =>
    String.fromCharCode(((ch.charCodeAt(0) - base + 2 * 2) % 26) + base),
  );
}
