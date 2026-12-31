/**
 * Checks whether the string [s] is happy.
 *
 * A string is happy if its length is at least 3 and every 3 consecutive letters are distinct.
 *
 * For example:
 * ```
 * isHappy("a") == false
 * isHappy("aa") == false
 * isHappy("abcd") == true
 * isHappy("aabb") == false
 * isHappy("adb") == true
 * isHappy("xyy") == false
 * ```
 */
fun isHappy(s: String): Boolean {
    // Work on code points, so that a character outside the BMP counts as one character.
    val chars = s.codePoints().toArray()
    if (chars.size < 3) return false
    return (0..chars.size - 3).all { i ->
        chars[i] != chars[i + 1] && chars[i + 1] != chars[i + 2] && chars[i] != chars[i + 2]
    }
}
