import java.util.Comparator;
import java.util.List;

public class Solution {

    /**
     * Removes the strings that have an odd length from a list of strings, and returns the
     * remaining strings in sorted order.
     *
     * <p>The result is in ascending order of string length. Strings of the same length are
     * sorted alphabetically, in the natural order of {@link String}. The list may contain
     * duplicates, and the result keeps them.
     *
     * <p>For example:
     * <pre>{@code
     * sortedListSum(List.of("aa", "a", "aaa"))        // returns ["aa"]
     * sortedListSum(List.of("ab", "a", "aaa", "cd"))  // returns ["ab", "cd"]
     * }</pre>
     *
     * @param lst the list of strings, which may be empty
     * @return a list of the strings of even length, sorted by length and then alphabetically
     */
    public static List<String> sortedListSum(List<String> lst) {
        return lst.stream()
                .filter(s -> s.length() % 2 == 0)
                .sorted(Comparator.comparingInt(String::length)
                        .thenComparing(Comparator.naturalOrder()))
                .toList();
    }
}
