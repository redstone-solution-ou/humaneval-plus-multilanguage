import java.util.*;

public class Solution {

    /**
     * Returns the given integers in "strange" order.
     *
     * <p>Strange sorting starts with the minimum value, then takes the maximum of the
     * remaining integers, then the minimum of the remaining integers, and so on.
     *
     * <p>Examples:
     * <pre>{@code
     * strangeSortList(List.of(1L, 2L, 3L, 4L)) // returns [1, 4, 2, 3]
     * strangeSortList(List.of(5L, 5L, 5L, 5L)) // returns [5, 5, 5, 5]
     * strangeSortList(List.of())               // returns []
     * }</pre>
     *
     * @param numbers the integers to order
     * @return a list of the same integers in strange order
     */
    public static List<Long> strangeSortList(List<Long> numbers) {
        List<Long> sorted = new ArrayList<>(numbers);
        Collections.sort(sorted);
        List<Long> result = new ArrayList<>(sorted.size());
        int low = 0;
        int high = sorted.size() - 1;
        while (low <= high) {
            result.add(sorted.get(low++));
            if (low <= high) {
                result.add(sorted.get(high--));
            }
        }
        return result;
    }
}
