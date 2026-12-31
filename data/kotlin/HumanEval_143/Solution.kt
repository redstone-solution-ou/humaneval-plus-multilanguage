/**
 * Returns the words of [sentence] whose lengths are prime numbers.
 *
 * The [sentence] contains some words separated by a space. The words of the result are
 * also separated by a space, in the same order as in the original sentence.
 *
 * Example 1:
 * ```
 * wordsInSentence("This is a test") // "is"
 * ```
 *
 * Example 2:
 * ```
 * wordsInSentence("lets go for swimming") // "go for"
 * ```
 *
 * Constraints:
 * - `1 <= sentence.length <= 100`
 * - [sentence] contains only letters and the spaces between the words
 */
fun wordsInSentence(sentence: String): String {
    return sentence.split(' ')
        .filter { isPrime(it.length) }
        .joinToString(" ")
}

private fun isPrime(n: Int): Boolean {
    if (n < 2) return false
    var divisor = 2
    while (divisor * divisor <= n) {
        if (n % divisor == 0) return false
        divisor++
    }
    return true
}
