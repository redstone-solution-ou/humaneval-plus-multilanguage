/**
 * For a given string, flips lowercase characters to uppercase and uppercase
 * characters to lowercase. All other characters stay unchanged.
 *
 * The string can hold non-ASCII text. A character is a Unicode code point, not
 * a byte or a UTF-16 code unit. A character is lowercase or uppercase if it has
 * the Unicode property `Lowercase` or `Uppercase`, so titlecase characters such
 * as "ǅ" stay unchanged. The conversions are the full, locale-independent
 * Unicode case mappings: one character can become several ("ß" becomes "SS"),
 * and a "Σ" at the end of a word becomes "ς" instead of "σ". The context for
 * this last rule is the original string.
 *
 * @example
 * flipCase("Hello"); // "hELLO"
 */
export function flipCase(text: string): string {
  throw new Error("not implemented");
}
