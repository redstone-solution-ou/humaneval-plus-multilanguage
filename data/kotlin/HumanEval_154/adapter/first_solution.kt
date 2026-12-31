/**
 * You are given two words. Returns `true` if the second word, or any of its rotations,
 * is a substring of the first word, and `false` otherwise.
 *
 * Examples:
 * ```
 * cycpatternCheck("abcd", "abd") == false
 * cycpatternCheck("hello", "ell") == true
 * cycpatternCheck("whassup", "psus") == false
 * cycpatternCheck("abab", "baa") == true
 * cycpatternCheck("efef", "eeff") == false
 * cycpatternCheck("himenss", "simen") == true
 * ```
 */
fun cycpatternCheck(a: String, b: String): Boolean {
    if (b.isEmpty()) return true
    if (b.length > a.length) return false
    return b.indices.any { i -> (b.substring(i) + b.substring(0, i)) in a }
}
