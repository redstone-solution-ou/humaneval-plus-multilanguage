import java.util.List;

public class Solution {

    /**
     * Filters a list of strings, keeping only the ones that start with the given prefix.
     *
     * <p>The kept strings stay in their original order, and duplicates are preserved.
     * Every string starts with the empty prefix.
     *
     * <p>The strings may contain non-ASCII text. A character is a Unicode code point,
     * not a byte or a UTF-16 code unit.
     *
     * <p>Examples:
     * <pre>{@code
     * filterByPrefix(List.of(), "a")
     *     // returns []
     * filterByPrefix(List.of("abc", "bcd", "cde", "array"), "a")
     *     // returns ["abc", "array"]
     * }</pre>
     *
     * @param strings the strings to filter
     * @param prefix the prefix to look for
     * @return the strings that start with {@code prefix}, in their original order
     */
    public static List<String> filterByPrefix(List<String> strings, String prefix) {
        return strings.stream()
                .filter(s -> s.startsWith(prefix))
                .toList();
    }
}
