public class Solution {

    /**
     * Returns the encoded string, obtained by shifting every character by 5 in the alphabet.
     *
     * <p>A character is a Unicode code point, not a byte or a UTF-16 unit.
     */
    public static String encodeShift(String s) {
        return s.codePoints()
                .map(ch -> Math.floorMod(ch + 5 - 'a', 26) + 'a')
                .collect(StringBuilder::new, StringBuilder::appendCodePoint, StringBuilder::append)
                .toString();
    }

    /**
     * Takes as input a string encoded with {@link #encodeShift(String)} and returns the decoded string.
     *
     * <p>A character is a Unicode code point, not a byte or a UTF-16 unit. Each code point of the
     * input gives exactly one letter from 'a' to 'z' in the result. A code point outside 'a' to 'z'
     * follows the same rule as the letters: its offset from 'a' (which can be negative) is shifted
     * back by 5 and reduced modulo 26 to a value from 0 to 25, which is the offset from 'a' of the
     * resulting letter.
     *
     * <p>Example:
     * <pre>{@code
     * decodeShift("fgh") // returns "abc"
     * }</pre>
     *
     * @param s the string to decode
     * @return the decoded string
     */
    public static String decodeShift(String s) {
        return s.codePoints()
                .map(ch -> Math.floorMod(ch - 5 - 'a', 26) + 'a')
                .collect(StringBuilder::new, StringBuilder::appendCodePoint, StringBuilder::append)
                .toString();
    }
}
