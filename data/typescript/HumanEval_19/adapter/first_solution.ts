const DIGIT_WORDS: readonly string[] = [
  "zero",
  "one",
  "two",
  "three",
  "four",
  "five",
  "six",
  "seven",
  "eight",
  "nine",
];

/**
 * Sorts a space-delimited string of number words from "zero" to "nine".
 *
 * Valid words are "zero", "one", "two", "three", "four", "five", "six",
 * "seven", "eight" and "nine".
 *
 * @param numbers - The number words, separated by single spaces.
 * @returns The string with the number words sorted from smallest to largest.
 *
 * @example
 * sortNumbers("three one five"); // "one three five"
 */
export function sortNumbers(numbers: string): string {
  return numbers
    .split(" ")
    .filter((word) => word !== "")
    .sort((a, b) => DIGIT_WORDS.indexOf(a) - DIGIT_WORDS.indexOf(b))
    .join(" ");
}
