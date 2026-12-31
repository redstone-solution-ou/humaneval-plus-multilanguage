public class Solution {

    /**
     * Computes the average of the integers from {@code n} through {@code m}
     * (both included), rounds it to the nearest integer, and converts that
     * integer to binary.
     *
     * <p>An average that lies exactly halfway between two integers is rounded to
     * the even one (for example, 26.5 is rounded to 26, and 705.5 to 706).
     *
     * <p>Examples:
     * <pre>{@code
     * roundedAvg(1, 5)   // returns "0b11"
     * roundedAvg(7, 5)   // returns -1L
     * roundedAvg(10, 20) // returns "0b1111"
     * roundedAvg(20, 33) // returns "0b11010"
     * }</pre>
     *
     * @param n the first integer of the range, positive
     * @param m the last integer of the range, positive
     * @return a {@code String} with the binary digits of the rounded average after
     *         the prefix {@code "0b"}, or the {@code Long} value {@code -1L} if
     *         {@code n} is greater than {@code m}
     */
    public static Object roundedAvg(long n, long m) {
        if (n > m) {
            return -1L;
        }
        // The average of consecutive integers is the midpoint of the range.
        long difference = m - n;
        long average = n + difference / 2;
        boolean halfway = difference % 2 != 0;
        if (halfway && average % 2 != 0) {
            average++;
        }
        return "0b" + Long.toBinaryString(average);
    }
}
