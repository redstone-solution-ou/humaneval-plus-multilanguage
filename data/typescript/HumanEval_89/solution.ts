/**
 * Encrypts a string by rotating the alphabet.
 *
 * The alphabet is rotated so that each letter shifts down by two multiplied
 * by two places (4 places), wrapping around from `z` to `a`. Only the lowercase
 * letters `a` to `z` are rotated; every other character is left unchanged.
 *
 * @param s - The string to encrypt.
 * @returns The encrypted string.
 *
 * @example
 * encrypt("hi"); // returns "lm"
 * encrypt("asdfghjkl"); // returns "ewhjklnop"
 * encrypt("gf"); // returns "kj"
 * encrypt("et"); // returns "ix"
 */
export function encrypt(s: string): string {
  const base = "a".charCodeAt(0);
  return s.replace(/[a-z]/g, (letter) =>
    String.fromCharCode(((letter.charCodeAt(0) - base + 4) % 26) + base),
  );
}
