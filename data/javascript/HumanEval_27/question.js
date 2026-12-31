/**
 * Flips the case of each character of a string: lowercase characters become
 * uppercase, and uppercase characters become lowercase. All other characters
 * stay the same.
 *
 * The string can contain non-ASCII text. A character is a Unicode code point,
 * not a byte or a UTF-16 code unit. The case of a character is given by the
 * Unicode properties Uppercase and Lowercase, so a titlecase character such as
 * "ǅ" stays the same. The conversions use the full, locale-independent Unicode
 * case mappings: one character can become several (for example, "ß" becomes
 * "SS"), and a capital sigma "Σ" at the end of a word becomes "ς", and "σ"
 * elsewhere.
 *
 * @example
 * flipCase("Hello"); // "hELLO"
 *
 * @param {string} string
 * @returns {string}
 */
export function flipCase(string) {
  throw new Error("not implemented");
}
