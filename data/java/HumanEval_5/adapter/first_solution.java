import java.util.ArrayList;
import java.util.List;

public class Solution {

    /**
     * Inserts the number {@code delimiter} between every two consecutive elements of the
     * list {@code numbers}.
     *
     * <pre>{@code
     * intersperse(List.of(), 4L)           // returns []
     * intersperse(List.of(1L, 2L, 3L), 4L) // returns [1, 4, 2, 4, 3]
     * }</pre>
     *
     * @param numbers the input list, which is not modified
     * @param delimiter the number to insert between consecutive elements
     * @return a list with the elements of {@code numbers}, separated by {@code delimiter}
     */
    public static List<Long> intersperse(List<Long> numbers, long delimiter) {
        List<Long> result = new ArrayList<>();
        boolean first = true;
        for (Long number : numbers) {
            if (!first) {
                result.add(delimiter);
            }
            result.add(number);
            first = false;
        }
        return result;
    }
}
