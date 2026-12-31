public class Solution {

    /**
     * Swaps the case of every letter of a string, or reverses the string if it has no letters.
     *
     * <p>Each lowercase letter is replaced by its uppercase form and each uppercase letter by its
     * lowercase form. All other characters are kept as they are, including letters that are neither
     * lowercase nor uppercase. If the string contains no letters at all, the result is the string
     * with its characters in reverse order.
     *
     * <p>A character is a Unicode code point, not a byte or a UTF-16 unit ({@code char}). The string
     * may contain non-ASCII text, including characters above U+FFFF. A letter is a code point for
     * which {@link Character#isLetter(int)} is true. Each letter is converted on its own,
     * independently of its neighbors and of the default locale, with the full Unicode case mapping,
     * so one letter may become several characters (for example, {@code "ß"} becomes {@code "SS"}).
     *
     * <p>Examples:
     * <pre>{@code
     * solve("1234") // returns "4321"
     * solve("ab")   // returns "AB"
     * solve("#a@C") // returns "#A@c"
     * }</pre>
     *
     * @param s the input string
     * @return the string with the case of its letters swapped, or the reversed string if it
     *     contains no letters
     */
    public static String solve(String s) {
        throw new UnsupportedOperationException("not implemented");
    }
}
