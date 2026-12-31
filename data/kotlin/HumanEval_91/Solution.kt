/**
 * You'll be given a string of words, and your task is to count the number
 * of boredoms. A boredom is a sentence that starts with the word "I".
 * Sentences are delimited by '.', '?' or '!'.
 *
 * For example:
 * ```
 * isBored("Hello world") // 0
 * isBored("The sky is blue. The sun is shining. I love this weather") // 1
 * ```
 */
fun isBored(s: String): Long {
    // The whitespace around each sentence is not a part of it, at the start of the text too.
    return s.split('.', '?', '!').count { it.trim().startsWith("I ") }.toLong()
}
