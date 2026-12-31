import java.util.*;

public class Solution {

    /**
     * Given a string of lowercase letters separated by spaces, returns a map from the
     * letter with the most repetitions to its number of occurrences.
     * If several letters have the same highest number of occurrences, returns all of them.
     *
     * <p>A letter is one Unicode code point (not a byte or a UTF-16 unit), and the string
     * can contain non-ASCII text. Each key of the map is a string that holds one letter.
     * The order of the entries in the map does not matter.
     *
     * <p>Examples:
     * <pre>{@code
     * histogram("a b c")      // {a=1, b=1, c=1}
     * histogram("a b b a")    // {a=2, b=2}
     * histogram("a b c a b")  // {a=2, b=2}
     * histogram("b b b b a")  // {b=4}
     * histogram("")           // {}
     * }</pre>
     *
     * @param test the letters, separated by spaces; may be empty
     * @return the most frequent letters, each with its number of occurrences
     */
    public static Map<String, Long> histogram(String test) {
        Map<String, Long> counts = new HashMap<>();
        long max = 0;
        for (String letter : test.split(" ")) {
            if (!letter.isEmpty()) {
                max = Math.max(max, counts.merge(letter, 1L, Long::sum));
            }
        }
        final long highest = max;
        counts.values().removeIf(count -> count != highest);
        return counts;
    }
}
