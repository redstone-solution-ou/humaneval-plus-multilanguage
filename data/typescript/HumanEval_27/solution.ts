/**
 * Matches one cased character. Group 1 is set only for a capital sigma at the
 * end of a word: the nearest character before it that is not case-ignorable is
 * cased, and the nearest such character after it is not.
 */
const CASED_CHARACTER =
  /((?<=(?!\p{Case_Ignorable})\p{Cased}\p{Case_Ignorable}*)\u03A3(?!\p{Case_Ignorable}*(?!\p{Case_Ignorable})\p{Cased}))|\p{Uppercase}|\p{Lowercase}/gu;

const UPPERCASE = /^\p{Uppercase}$/u;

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
  return text.replace(
    CASED_CHARACTER,
    (character: string, finalSigma: string | undefined): string => {
      if (finalSigma !== undefined) {
        return "\u03C2";
      }
      return UPPERCASE.test(character)
        ? character.toLowerCase()
        : character.toUpperCase();
    },
  );
}
