/**
 * You'll be given a string of words, and your task is to count the number
 * of boredoms. A boredom is a sentence that starts with the word "I".
 * Sentences are delimited by '.', '?' or '!'.
 *
 * @example
 * isBored("Hello world"); // 0
 *
 * @example
 * isBored("The sky is blue. The sun is shining. I love this weather"); // 1
 */
export function isBored(s: string): number {
  return s
    .split(/[.?!]/)
    .filter((sentence) => sentence.trim().startsWith("I ")).length;
}
