import java.util.List;

public class Solution {

    /**
     * Filters a list of strings, keeping only those that contain the given substring.
     * The order of the strings is preserved.
     *
     * <pre>{@code
     * filterBySubstring(List.of(), "a")
     *     // returns []
     * filterBySubstring(List.of("abc", "bacd", "cde", "array"), "a")
     *     // returns ["abc", "bacd", "array"]
     * }</pre>
     *
     * @param strings   the strings to filter
     * @param substring the substring to look for
     * @return the strings that contain {@code substring}, in their original order
     */
    public static List<String> filterBySubstring(List<String> strings, String substring) {
        return strings.stream()
                .filter(s -> s.contains(substring))
                .toList();
    }
}
