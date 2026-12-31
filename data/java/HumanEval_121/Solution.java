import java.util.List;

public class Solution {

    /**
     * Returns the sum of all of the odd elements that are at even positions
     * (0-based indices 0, 2, 4, ...) of a non-empty list of integers.
     *
     * <p>Examples:
     * <pre>{@code
     * sumOddAtEvenPositions(List.of(5L, 8L, 7L, 1L))       // returns 12
     * sumOddAtEvenPositions(List.of(3L, 3L, 3L, 3L, 3L))   // returns 9
     * sumOddAtEvenPositions(List.of(30L, 13L, 24L, 321L))  // returns 0
     * }</pre>
     *
     * @param numbers a non-empty list of integers, which may be negative
     * @return the sum of the odd elements at even indices, or 0 if there are none
     */
    public static long sumOddAtEvenPositions(List<Long> numbers) {
        long sum = 0;
        int index = 0;
        for (long number : numbers) {
            if (index % 2 == 0 && number % 2 != 0) {
                sum += number;
            }
            index++;
        }
        return sum;
    }
}
