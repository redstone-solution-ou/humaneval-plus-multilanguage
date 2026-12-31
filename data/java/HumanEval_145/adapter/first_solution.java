import java.util.Arrays;
import java.util.Comparator;

public class Solution {

    /**
     * Sorts the given array of integers in ascending order according to the
     * sum of their digits.
     *
     * <p>Note: if there are several items with similar sum of their digits,
     * order them based on their index in the original array.
     *
     * <p>For example:
     * <pre>{@code
     * orderByPoints(new long[] {1, 11, -1, -11, -12}) // returns {-1, -11, 1, -12, 11}
     * orderByPoints(new long[] {})                    // returns {}
     * }</pre>
     *
     * @param nums the integers to sort
     * @return a new array with the integers ordered by the sum of their digits
     */
    public static long[] orderByPoints(long[] nums) {
        // The sort of an ordered stream is stable, so ties keep their original order.
        return Arrays.stream(nums)
                .boxed()
                .sorted(Comparator.comparingInt(Solution::digitSum))
                .mapToLong(Long::longValue)
                .toArray();
    }

    /** Sums the digits of n; the leading digit of a negative number counts as negative. */
    private static int digitSum(long n) {
        String text = Long.toString(n);
        int start = n < 0 ? 1 : 0;
        int first = text.charAt(start) - '0';
        int sum = n < 0 ? -first : first;
        for (int i = start + 1; i < text.length(); i++) {
            sum += text.charAt(i) - '0';
        }
        return sum;
    }
}
