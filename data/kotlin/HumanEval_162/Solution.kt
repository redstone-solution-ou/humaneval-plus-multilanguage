import java.security.MessageDigest

/**
 * Returns the MD5 hash of the UTF-8 encoding of [text], as a string of 32 lowercase
 * hexadecimal digits, or `null` if [text] is empty.
 *
 * Example:
 * ```
 * stringToMd5("Hello world") == "3e25960a79dbc69b674cd4ec67a72c62"
 * ```
 */
fun stringToMd5(text: String): String? {
    if (text.isEmpty()) return null
    val digest = MessageDigest.getInstance("MD5").digest(text.toByteArray(Charsets.UTF_8))
    return digest.joinToString("") { byte ->
        (byte.toInt() and 0xff).toString(16).padStart(2, '0')
    }
}
