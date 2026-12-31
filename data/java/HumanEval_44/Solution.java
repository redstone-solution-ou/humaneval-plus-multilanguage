public class Solution {

    /**
     * Changes the numerical base of the non-negative input number {@code x} to {@code base}.
     *
     * <p>Examples:
     * <pre>{@code
     * changeBase(8, 3) returns "22"
     * changeBase(8, 2) returns "1000"
     * changeBase(7, 2) returns "111"
     * }</pre>
     *
     * @param x the number to convert
     * @param base the target base, at least 2 and less than 10
     * @return the string representation of {@code x} after the conversion
     */
    public static String changeBase(long x, long base) {
        if (x == 0) {
            return "0";
        }
        StringBuilder digits = new StringBuilder();
        while (x > 0) {
            digits.append(x % base);
            x /= base;
        }
        return digits.reverse().toString();
    }
}
