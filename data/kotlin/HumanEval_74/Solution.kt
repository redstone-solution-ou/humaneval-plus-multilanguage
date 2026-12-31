/**
 * Returns the list whose strings have the smaller total number of characters.
 *
 * If the two lists have the same total number of characters, returns [lst1].
 *
 * A character is a Unicode code point, not a byte or a UTF-16 unit: for example,
 * an emoji above U+FFFF, which takes two `Char` values, counts as one character.
 *
 * Examples:
 * ```
 * totalMatch(listOf(), listOf()) // => []
 * totalMatch(listOf("hi", "admin"), listOf("hI", "Hi")) // => ["hI", "Hi"]
 * totalMatch(listOf("hi", "admin"), listOf("hi", "hi", "admin", "project")) // => ["hi", "admin"]
 * totalMatch(listOf("hi", "admin"), listOf("hI", "hi", "hi")) // => ["hI", "hi", "hi"]
 * totalMatch(listOf("4"), listOf("1", "2", "3", "4", "5")) // => ["4"]
 * ```
 */
fun totalMatch(lst1: List<String>, lst2: List<String>): List<String> {
    return if (totalCodePoints(lst1) <= totalCodePoints(lst2)) lst1 else lst2
}

private fun totalCodePoints(strings: List<String>): Long =
    strings.sumOf { it.codePointCount(0, it.length).toLong() }
