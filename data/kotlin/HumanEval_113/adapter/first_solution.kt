/**
 * Given a list of strings, where each string consists of only digits, returns a list of sentences.
 *
 * Element `i` of the result is the sentence
 * `"the number of odd elements in the string i of the input."`
 * in which every letter `i` is replaced by the number of odd digits in the `i`-th string
 * of the input, as the examples show.
 *
 * Examples:
 * ```
 * oddCount(listOf("1234567"))
 * // ["the number of odd elements 4n the str4ng 4 of the 4nput."]
 *
 * oddCount(listOf("3", "11111111"))
 * // ["the number of odd elements 1n the str1ng 1 of the 1nput.",
 * //  "the number of odd elements 8n the str8ng 8 of the 8nput."]
 * ```
 */
fun oddCount(strings: List<String>): List<String> {
    return strings.map { digits ->
        val n = digits.count { it in "13579" }
        "the number of odd elements ${n}n the str${n}ng $n of the ${n}nput."
    }
}
