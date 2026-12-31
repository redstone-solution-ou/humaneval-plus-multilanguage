/**
 * Returns `true` if all keys of the given [map] are strings in lower case, or if all keys
 * are strings in upper case. Returns `false` otherwise.
 *
 * A string is in lower case if it contains at least one letter and none of its letters is
 * upper case; a string is in upper case if it contains at least one letter and none of its
 * letters is lower case. Characters that are not letters are otherwise ignored.
 *
 * The function returns `false` if the given map is empty.
 *
 * Examples:
 * ```
 * checkDictCase(mapOf("a" to "apple", "b" to "banana")) // true
 * checkDictCase(mapOf("a" to "apple", "A" to "banana", "B" to "banana")) // false
 * checkDictCase(mapOf("a" to "apple", 8 to "banana")) // false
 * checkDictCase(mapOf("Name" to "John", "Age" to "36", "City" to "Houston")) // false
 * checkDictCase(mapOf("STATE" to "NC", "ZIP" to "12345")) // true
 * ```
 */
fun checkDictCase(map: Map<*, *>): Boolean {
    if (map.isEmpty()) return false
    return map.keys.all { it is String && it.isInLowerCase() } ||
        map.keys.all { it is String && it.isInUpperCase() }
}

private fun String.isInLowerCase(): Boolean =
    any { it.isLowerCase() } && none { it.isUpperCase() || it.isTitleCase() }

private fun String.isInUpperCase(): Boolean =
    any { it.isUpperCase() } && none { it.isLowerCase() || it.isTitleCase() }
