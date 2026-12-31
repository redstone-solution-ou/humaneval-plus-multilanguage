import java.util.*;

public class Solution {

    /**
     * Returns the greatest integer that is greater than zero and whose frequency in the
     * list is greater than or equal to the value of the integer itself.
     *
     * <p>The frequency of an integer is the number of times it appears in the list.
     *
     * <p>Examples:
     * <pre>{@code
     * search(List.of(4L, 1L, 2L, 2L, 3L, 1L)) == 2
     * search(List.of(1L, 2L, 2L, 3L, 3L, 3L, 4L, 4L, 4L)) == 3
     * search(List.of(5L, 5L, 4L, 4L, 4L)) == -1
     * }</pre>
     *
     * @param numbers a non-empty list of positive integers
     * @return the greatest such integer, or -1 if there is none
     */
    public static long search(List<Long> numbers) {
        Map<Long, Long> frequencies = new HashMap<>();
        for (Long number : numbers) {
            frequencies.merge(number, 1L, Long::sum);
        }
        long best = -1;
        for (Map.Entry<Long, Long> entry : frequencies.entrySet()) {
            long value = entry.getKey();
            long frequency = entry.getValue();
            if (value > 0 && frequency >= value) {
                best = Math.max(best, value);
            }
        }
        return best;
    }
}
