import java.util.List;

public class Solution {

    /**
     * Checks whether two strings of parentheses can be concatenated, in some order,
     * to form a good string.
     *
     * <p>You are given a list of two strings. Both strings consist of open parentheses
     * {@code '('} and close parentheses {@code ')'} only. A string is considered to be good
     * if and only if all of its parentheses are balanced. For example, the string
     * {@code "(())()"} is good, while the string {@code "())"} is not.
     *
     * <p>Examples:
     * <pre>{@code
     * matchParens(List.of("()(", ")"))  // returns "Yes"
     * matchParens(List.of(")", ")"))    // returns "No"
     * }</pre>
     *
     * @param parts a list of two strings of parentheses
     * @return {@code "Yes"} if there is a way to make a good string, {@code "No"} otherwise
     */
    public static String matchParens(List<String> parts) {
        String first = parts.get(0);
        String second = parts.get(1);
        return isBalanced(first + second) || isBalanced(second + first) ? "Yes" : "No";
    }

    private static boolean isBalanced(String s) {
        int depth = 0;
        for (int i = 0; i < s.length(); i++) {
            depth += s.charAt(i) == '(' ? 1 : -1;
            if (depth < 0) {
                return false;
            }
        }
        return depth == 0;
    }
}
