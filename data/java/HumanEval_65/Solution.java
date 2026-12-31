public class Solution {

    /**
     * Circularly shifts the decimal digits of the integer {@code x} to the right by
     * {@code shift} positions and returns the result as a string.
     *
     * <p>If {@code shift} is greater than the number of digits, returns the digits reversed.
     *
     * <pre>{@code
     * circularShift(12, 1) // returns "21"
     * circularShift(12, 2) // returns "12"
     * }</pre>
     *
     * @param x     the non-negative integer whose digits are shifted
     * @param shift the non-negative number of positions to shift by
     * @return the shifted digits, including any leading zeros
     */
    public static String circularShift(long x, long shift) {
        String digits = Long.toString(x);
        if (shift > digits.length()) {
            return new StringBuilder(digits).reverse().toString();
        }
        int split = digits.length() - (int) shift;
        return digits.substring(split) + digits.substring(0, split);
    }
}
