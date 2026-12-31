/**
 * You will be given a string of words separated by commas or spaces. Your task is
 * to split the string into words and return an array of the words.
 *
 * @example
 * wordsString("Hi, my name is John"); // ["Hi", "my", "name", "is", "John"]
 * wordsString("One, two, three, four, five, six"); // ["One", "two", "three", "four", "five", "six"]
 *
 * @param {string} s
 * @returns {string[]}
 */
export function wordsString(s) {
  return s.split(/[\s,]+/).filter((word) => word !== "");
}
