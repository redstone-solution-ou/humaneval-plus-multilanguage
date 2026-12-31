import java.util.ArrayList;
import java.util.List;

public class Solution {

    /**
     * Returns the list of all non-empty prefixes of the input string, from shortest to longest.
     *
     * <p>A character is a Unicode code point, not a byte or a UTF-16 {@code char}: a prefix never
     * splits a surrogate pair. The result is empty if the input string is empty.
     *
     * <p>Examples:
     * <pre>{@code
     * allPrefixes("abc")  // returns ["a", "ab", "abc"]
     * }</pre>
     *
     * @param string the input string, which may contain non-ASCII text
     * @return all the prefixes of {@code string}, from shortest to longest
     */
    public static List<String> allPrefixes(String string) {
        List<String> prefixes = new ArrayList<>();
        int end = 0;
        while (end < string.length()) {
            end = string.offsetByCodePoints(end, 1);
            prefixes.add(string.substring(0, end));
        }
        return prefixes;
    }
}
