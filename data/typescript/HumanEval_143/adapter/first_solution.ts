/**
 * You are given a string representing a sentence. The sentence contains some
 * words separated by a space, and you have to return a string that contains
 * the words from the original sentence whose lengths are prime numbers. The
 * order of the words in the new string should be the same as in the original
 * one.
 *
 * Constraints:
 * - `1 <= sentence.length <= 100`
 * - `sentence` contains only letters (and the spaces between the words)
 *
 * @param sentence - The words, separated by a space.
 * @returns The words of prime length, joined by a single space.
 *
 * @example
 * wordsInSentence("This is a test"); // "is"
 *
 * @example
 * wordsInSentence("lets go for swimming"); // "go for"
 */
export function wordsInSentence(sentence: string): string {
  return sentence
    .split(/\s+/)
    .filter((word) => isPrime(word.length))
    .join(" ");
}

function isPrime(n: number): boolean {
  if (n < 2) {
    return false;
  }
  for (let d = 2; d * d <= n; d++) {
    if (n % d === 0) {
      return false;
    }
  }
  return true;
}
