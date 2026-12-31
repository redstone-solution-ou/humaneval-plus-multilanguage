/**
 * Encrypts [s] by rotating the alphabet, and returns the encrypted string.
 *
 * Each lowercase letter (`'a'..'z'`) shifts forward by two multiplied by two places
 * (that is, 4 places), and wraps around from `'z'` to `'a'`. All other characters
 * stay unchanged.
 *
 * For example:
 * ```
 * encrypt("hi")        // returns "lm"
 * encrypt("asdfghjkl") // returns "ewhjklnop"
 * encrypt("gf")        // returns "kj"
 * encrypt("et")        // returns "ix"
 * ```
 */
fun encrypt(s: String): String {
    return buildString(s.length) {
        for (ch in s) {
            append(if (ch in 'a'..'z') 'a' + (ch - 'a' + 4) % 26 else ch)
        }
    }
}
