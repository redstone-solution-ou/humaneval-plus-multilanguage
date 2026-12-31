import java.util.List;

public class Solution {

    /**
     * Accepts two lists of strings and returns the list whose strings have, in total,
     * fewer characters than the strings of the other list.
     *
     * <p>If the two lists have the same number of characters, returns the first list.
     *
     * <p>A character is a Unicode code point, not a byte or a UTF-16 code unit
     * ({@code char}): for example, an emoji such as U+1F600 counts as one character.
     *
     * <p>Examples:
     * <pre>{@code
     * totalMatch(List.of(), List.of())
     *     // returns []
     * totalMatch(List.of("hi", "admin"), List.of("hI", "Hi"))
     *     // returns ["hI", "Hi"]
     * totalMatch(List.of("hi", "admin"), List.of("hi", "hi", "admin", "project"))
     *     // returns ["hi", "admin"]
     * totalMatch(List.of("hi", "admin"), List.of("hI", "hi", "hi"))
     *     // returns ["hI", "hi", "hi"]
     * totalMatch(List.of("4"), List.of("1", "2", "3", "4", "5"))
     *     // returns ["4"]
     * }</pre>
     *
     * @param lst1 the first list of strings
     * @param lst2 the second list of strings
     * @return the list with the smaller total number of characters, or {@code lst1} on a tie
     */
    public static List<String> totalMatch(List<String> lst1, List<String> lst2) {
        return countCharacters(lst1) <= countCharacters(lst2) ? lst1 : lst2;
    }

    private static long countCharacters(List<String> strings) {
        long total = 0;
        for (String s : strings) {
            total += s.codePointCount(0, s.length());
        }
        return total;
    }
}
