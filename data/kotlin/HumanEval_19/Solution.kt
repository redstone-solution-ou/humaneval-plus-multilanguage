private val DIGIT_VALUES: Map<String, Int> =
    listOf("zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine")
        .withIndex()
        .associate { (value, word) -> word to value }

/**
 * Sorts a space-delimited string of number words from "zero" to "nine".
 *
 * Valid words are "zero", "one", "two", "three", "four", "five", "six", "seven", "eight" and "nine".
 * Returns the string with the words sorted from the smallest number to the largest.
 *
 * Example:
 * ```
 * sortNumbers("three one five") // "one three five"
 * ```
 */
fun sortNumbers(numbers: String): String {
    return numbers.split(" ")
        .filter { it.isNotEmpty() }
        .sortedBy { DIGIT_VALUES.getValue(it) }
        .joinToString(" ")
}
