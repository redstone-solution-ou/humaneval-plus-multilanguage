const NUMBER_WORDS = [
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
 * Sorts a space-delimited string of number words from smallest to largest.
 *
 * Valid words are 'zero', 'one', 'two', 'three', 'four', 'five', 'six',
 * 'seven', 'eight' and 'nine'. An empty string gives an empty string.
 *
 * @param {string} numbers - Number words separated by spaces.
 * @returns {string} The same words, sorted by numeric value and separated by spaces.
 *
 * @example
 * sortNumbers('three one five'); // 'one three five'
 */
export function sortNumbers(numbers) {
  return numbers
    .split(" ")
    .filter((word) => word !== "")
    .sort((a, b) => NUMBER_WORDS.indexOf(a) - NUMBER_WORDS.indexOf(b))
    .join(" ");
}
