import java.util.*;

public class Solution {

    /**
     * Returns the distinct elements that occur in both lists, sorted in ascending order.
     *
     * <p>Examples:
     * <pre>{@code
     * common(List.of(1L, 4L, 3L, 34L, 653L, 2L, 5L), List.of(5L, 7L, 1L, 5L, 9L, 653L, 121L))
     *     // returns [1, 5, 653]
     * common(List.of(5L, 3L, 2L, 8L), List.of(3L, 2L))
     *     // returns [2, 3]
     * }</pre>
     *
     * @param l1 the first list
     * @param l2 the second list
     * @return the sorted list of the unique common elements
     */
    public static List<Long> common(List<Long> l1, List<Long> l2) {
        SortedSet<Long> shared = new TreeSet<>(l1);
        shared.retainAll(new HashSet<>(l2));
        return new ArrayList<>(shared);
    }
}
