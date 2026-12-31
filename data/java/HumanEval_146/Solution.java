import java.util.List;

public class Solution {

    /**
     * Returns the number of elements of {@code nums} that are greater than 10
     * and whose first and last decimal digits are both odd (1, 3, 5, 7, 9).
     *
     * <p>For example:
     * <pre>{@code
     * specialFilter(List.of(15L, -73L, 14L, -15L)) // returns 1
     * specialFilter(List.of(33L, -2L, -3L, 45L, 21L, 109L)) // returns 2
     * }</pre>
     *
     * @param nums the numbers to examine
     * @return the number of elements that satisfy both conditions
     */
    public static long specialFilter(List<Long> nums) {
        long count = 0;
        for (long n : nums) {
            if (n > 10 && n % 2 != 0 && firstDigit(n) % 2 != 0) {
                count++;
            }
        }
        return count;
    }

    private static long firstDigit(long n) {
        while (n >= 10) {
            n /= 10;
        }
        return n;
    }
}
