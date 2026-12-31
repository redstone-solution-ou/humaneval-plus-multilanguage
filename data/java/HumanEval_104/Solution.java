import java.util.List;

public class Solution {

    /**
     * Given a list of positive integers {@code x}, returns a sorted list of all
     * elements that do not have any even digit.
     *
     * <p>Note: the returned list is sorted in increasing order.
     *
     * <p>For example:
     * <pre>{@code
     * uniqueDigits(List.of(15L, 33L, 1422L, 1L))     // returns [1, 15, 33]
     * uniqueDigits(List.of(152L, 323L, 1422L, 10L))  // returns []
     * }</pre>
     *
     * @param x a list of positive integers
     * @return the elements of {@code x} without any even digit, in increasing order
     */
    public static List<Long> uniqueDigits(List<Long> x) {
        return x.stream()
                .filter(Solution::hasOnlyOddDigits)
                .sorted()
                .toList();
    }

    private static boolean hasOnlyOddDigits(long n) {
        for (long rest = n; rest > 0; rest /= 10) {
            if (rest % 2 == 0) {
                return false;
            }
        }
        return true;
    }
}
