import java.util.HashSet;
import java.util.Set;

public class Solution {

    /**
     * Checks whether an array of integers contains two distinct elements that sum to zero.
     *
     * <p>Two elements are distinct if they are at different positions in the array; their
     * values may be equal.
     *
     * <pre>{@code
     * pairsSumToZero(new long[] {1, 3, 5, 0})         // returns false
     * pairsSumToZero(new long[] {1, 3, -2, 1})        // returns false
     * pairsSumToZero(new long[] {1, 2, 3, 7})         // returns false
     * pairsSumToZero(new long[] {2, 4, -5, 3, 5, 7})  // returns true
     * pairsSumToZero(new long[] {1})                  // returns false
     * }</pre>
     *
     * @param numbers the integers to examine
     * @return {@code true} if two distinct elements of the array sum to zero,
     *         {@code false} otherwise
     */
    public static boolean pairsSumToZero(long[] numbers) {
        Set<Long> seen = new HashSet<>();
        for (long number : numbers) {
            // Long.MIN_VALUE has no opposite in the range of long.
            if (number != Long.MIN_VALUE && seen.contains(-number)) {
                return true;
            }
            seen.add(number);
        }
        return false;
    }
}
