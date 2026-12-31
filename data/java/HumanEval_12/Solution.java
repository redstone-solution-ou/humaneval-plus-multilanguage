import java.util.List;
import java.util.Optional;

public class Solution {

    /**
     * Returns the longest string of the given list.
     *
     * <p>If several strings share the greatest length, the first one of them is returned.
     * If the list is empty, the result is {@link Optional#empty()}.
     *
     * <p>The strings may contain non-ASCII text. The length of a string is its number of
     * characters, where a character is a Unicode code point, not a byte or a UTF-16 unit
     * (so it can differ from {@link String#length()}).
     *
     * <p>Examples:
     * <pre>{@code
     * longest(List.of())                  // Optional.empty()
     * longest(List.of("a", "b", "c"))     // Optional.of("a")
     * longest(List.of("a", "bb", "ccc"))  // Optional.of("ccc")
     * }</pre>
     *
     * @param strings the strings to search, never null and without null elements
     * @return the first string of the greatest length, or an empty Optional if the list is empty
     */
    public static Optional<String> longest(List<String> strings) {
        String best = null;
        int bestLength = -1;
        for (String s : strings) {
            int length = s.codePointCount(0, s.length());
            if (length > bestLength) {
                best = s;
                bestLength = length;
            }
        }
        return Optional.ofNullable(best);
    }
}
