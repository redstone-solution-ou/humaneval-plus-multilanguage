/**
 * You will be given a string of words separated by commas or spaces. Your task
 * is to split the string into words and return an array of the words.
 *
 * Any whitespace character counts as a space, and the result never contains
 * empty strings.
 *
 * @example
 * wordsString("Hi, my name is John"); // ["Hi", "my", "name", "is", "John"]
 * wordsString("One, two, three, four, five, six"); // ["One", "two", "three", "four", "five", "six"]
 */
export function wordsString(s: string): string[] {
  return s.split(/[\s,]+/).filter((word) => word.length > 0);
}
