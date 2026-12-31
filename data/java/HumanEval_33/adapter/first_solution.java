import java.util.ArrayList;
import java.util.List;

public class Solution {

    /**
     * Returns a new list that is identical to {@code l} at the indices that are not divisible by
     * three, while its values at the indices that are divisible by three are the values of {@code l}
     * at those same indices, sorted in ascending order. Indices start at 0.
     *
     * <p>The input list is not modified, and it may be unmodifiable.
     *
     * <p>Examples:
     * <pre>{@code
     * sortThird(List.of(1L, 2L, 3L)) returns [1, 2, 3]
     * sortThird(List.of(5L, 6L, 3L, 4L, 8L, 9L, 2L)) returns [2, 6, 3, 4, 8, 9, 5]
     * }</pre>
     *
     * @param l the list of integers
     * @return a new list with the values at the indices divisible by three sorted
     */
    public static List<Long> sortThird(List<Long> l) {
        List<Long> result = new ArrayList<>(l);
        List<Long> thirds = new ArrayList<>();
        for (int i = 0; i < result.size(); i += 3) {
            thirds.add(result.get(i));
        }
        thirds.sort(null);
        for (int i = 0; i < thirds.size(); i++) {
            result.set(3 * i, thirds.get(i));
        }
        return result;
    }
}
