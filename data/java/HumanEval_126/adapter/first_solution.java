import java.util.List;

public class Solution {

    /**
     * Returns whether the given numbers are sorted in ascending order.
     *
     * <p>A number may appear at most twice: if the list has more than one duplicate of the same
     * number, the result is {@code false}. The list contains only non-negative integers.
     *
     * <p>Examples:
     * <pre>{@code
     * isSorted(List.of(5L))                          // true
     * isSorted(List.of(1L, 2L, 3L, 4L, 5L))          // true
     * isSorted(List.of(1L, 3L, 2L, 4L, 5L))          // false
     * isSorted(List.of(1L, 2L, 3L, 4L, 5L, 6L))      // true
     * isSorted(List.of(1L, 2L, 3L, 4L, 5L, 6L, 7L))  // true
     * isSorted(List.of(1L, 3L, 2L, 4L, 5L, 6L, 7L))  // false
     * isSorted(List.of(1L, 2L, 2L, 3L, 3L, 4L))      // true
     * isSorted(List.of(1L, 2L, 2L, 2L, 3L, 4L))      // false
     * }</pre>
     *
     * @param numbers the non-negative integers to check
     * @return {@code true} if the list is in ascending order and no number appears more than twice
     */
    public static boolean isSorted(List<Long> numbers) {
        long previous = 0;
        int count = 0;
        for (long number : numbers) {
            if (count > 0 && number < previous) {
                return false;
            }
            count = count > 0 && number == previous ? count + 1 : 1;
            if (count > 2) {
                return false;
            }
            previous = number;
        }
        return true;
    }
}
