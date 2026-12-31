import java.util.*;

public class Solution {

    /**
     * Filters the given list of arbitrary values, keeping only the integers.
     *
     * <p>The integers in the list are {@code Long} values. Values of any other type
     * (for example {@code Double}, {@code Boolean}, {@code String}, {@code List},
     * {@code Map} or {@code null}) are dropped, and nested collections are not searched.
     * The integers keep their original order.
     *
     * <pre>{@code
     * filterIntegers(List.of("a", 3.14, 5L))
     *     returns [5]
     * filterIntegers(List.of(1L, 2L, 3L, "abc", Map.of(), List.of()))
     *     returns [1, 2, 3]
     * }</pre>
     *
     * @param values the values to filter, which may contain {@code null}
     * @return the integers of {@code values}, in order
     */
    public static List<Long> filterIntegers(List<?> values) {
        List<Long> integers = new ArrayList<>();
        for (Object value : values) {
            if (value instanceof Long number) {
                integers.add(number);
            }
        }
        return integers;
    }
}
