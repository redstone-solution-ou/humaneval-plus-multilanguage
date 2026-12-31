/**
 * Replaces the spaces of a string with underscores and dashes.
 *
 * Each space in `text` becomes an underscore (`_`), but each run of more than
 * 2 consecutive spaces becomes a single dash (`-`) as a whole.
 *
 * Only the space character (U+0020) counts as a space. The text can contain
 * non-ASCII characters: a character is a Unicode code point, not a byte or a
 * UTF-16 code unit. All characters other than spaces stay unchanged.
 *
 * @example
 * fixSpaces("Example"); // "Example"
 * fixSpaces("Example 1"); // "Example_1"
 * fixSpaces(" Example 2"); // "_Example_2"
 * fixSpaces(" Example   3"); // "_Example-3"
 *
 * @param text - The text to transform.
 * @returns The text with its spaces replaced.
 */
export function fixSpaces(text: string): string {
  return text.replace(/ +/g, (run) =>
    run.length > 2 ? "-" : "_".repeat(run.length),
  );
}
