import java.util.List;

public class Solution {
    /**
     * Given a list of strings, where each string consists of only digits, returns a list.
     * Each element {@code i} of the output should be
     * {@code "the number of odd elements in the string i of the input."}
     * where all the i's should be replaced by the number of odd digits in the
     * i'th string of the input.
     *
     * <pre>{@code
     * oddCount(List.of("1234567"))
     *     // returns ["the number of odd elements 4n the str4ng 4 of the 4nput."]
     * oddCount(List.of("3", "11111111"))
     *     // returns ["the number of odd elements 1n the str1ng 1 of the 1nput.",
     *     //          "the number of odd elements 8n the str8ng 8 of the 8nput."]
     * }</pre>
     *
     * @param lst the strings of digits
     * @return the list of sentences, one for each string of the input, in the same order
     */
    public static List<String> oddCount(List<String> lst) {
        return lst.stream().map(Solution::describe).toList();
    }

    private static String describe(String digits) {
        long count = digits.chars().filter(ch -> (ch - '0') % 2 != 0).count();
        return "the number of odd elements in the string i of the input."
                .replace("i", Long.toString(count));
    }
}
