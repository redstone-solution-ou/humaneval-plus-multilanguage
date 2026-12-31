import java.util.*;

public class Solution {

    /**
     * From a list of integers, removes all elements that occur more than once.
     * Keeps the order of the remaining elements the same as in the input.
     *
     * <pre>{@code
     * removeDuplicates(List.of(1L, 2L, 3L, 2L, 4L)) // returns [1, 3, 4]
     * }</pre>
     *
     * @param numbers the input list
     * @return a list of the elements that occur exactly once in {@code numbers}, in input order
     */
    public static List<Long> removeDuplicates(List<Long> numbers) {
        Map<Long, Integer> counts = new HashMap<>();
        for (Long number : numbers) {
            counts.merge(number, 1, Integer::sum);
        }
        List<Long> result = new ArrayList<>();
        for (Long number : numbers) {
            if (counts.get(number) == 1) {
                result.add(number);
            }
        }
        return result;
    }
}
