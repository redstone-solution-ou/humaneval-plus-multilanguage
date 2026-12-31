public class Solution {

    /**
     * A closed interval of integers: it includes both {@code start} and {@code end}.
     *
     * @param start the first integer of the interval
     * @param end the last integer of the interval, with {@code start <= end}
     */
    public record Interval(long start, long end) {}

    /**
     * Determines whether the length of the intersection of two intervals is a prime number.
     *
     * <p>Each interval is a pair of integers, for example {@code new Interval(1, 2)}. The
     * intervals are closed, which means that an interval includes both its start and its end.
     * For each given interval, it is assumed that its start is less than or equal to its end.
     *
     * <p>For example, the intersection of the intervals (1, 3) and (2, 4) is (2, 3). Its length
     * is 1, which is not a prime number.
     *
     * <p>Examples:
     * <pre>{@code
     * intersection(new Interval(1, 2), new Interval(2, 3))    // returns "NO"
     * intersection(new Interval(-1, 1), new Interval(0, 4))   // returns "NO"
     * intersection(new Interval(-3, -1), new Interval(-5, 5)) // returns "YES"
     * }</pre>
     *
     * @param interval1 the first interval
     * @param interval2 the second interval
     * @return {@code "YES"} if the length of the intersection is a prime number; {@code "NO"}
     *     otherwise, or if the two intervals don't intersect
     */
    public static String intersection(Interval interval1, Interval interval2) {
        long start = Math.max(interval1.start(), interval2.start());
        long end = Math.min(interval1.end(), interval2.end());
        return start < end && isPrime(end - start) ? "YES" : "NO";
    }

    private static boolean isPrime(long n) {
        if (n < 2) {
            return false;
        }
        if (n % 2 == 0) {
            return n == 2;
        }
        for (long d = 3; d <= n / d; d += 2) {
            if (n % d == 0) {
                return false;
            }
        }
        return true;
    }
}
