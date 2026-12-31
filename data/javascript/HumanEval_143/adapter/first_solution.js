/**
 * Returns the words of a sentence whose lengths are prime numbers.
 *
 * The sentence contains words separated by a space. The result is a string
 * that contains the selected words, separated by a space, in the same order
 * as in the original sentence.
 *
 * Constraints:
 *   - 1 <= sentence.length <= 100
 *   - sentence contains only letters (and the spaces between the words)
 *
 * @example
 * wordsInSentence("This is a test"); // "is"
 *
 * @example
 * wordsInSentence("lets go for swimming"); // "go for"
 *
 * @param {string} sentence - The words, separated by a space.
 * @returns {string} The words of prime length, separated by a space.
 */
export function wordsInSentence(sentence) {
  return sentence
    .split(/\s+/)
    .filter((word) => isPrime(word.length))
    .join(" ");
}

function isPrime(n) {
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
