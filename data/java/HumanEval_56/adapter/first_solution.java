public class Solution {

    /**
     * Checks whether a string of angle brackets is correctly balanced.
     *
     * <p>Examples:
     * <pre>{@code
     * correctBracketing("<")      // false
     * correctBracketing("<>")     // true
     * correctBracketing("<<><>>") // true
     * correctBracketing("><<>")   // false
     * }</pre>
     *
     * @param brackets a string of {@code '<'} and {@code '>'} characters
     * @return {@code true} if every opening bracket has a corresponding closing bracket,
     *         {@code false} otherwise
     */
    public static boolean correctBracketing(String brackets) {
        int depth = 0;
        for (int i = 0; i < brackets.length(); i++) {
            char ch = brackets.charAt(i);
            if (ch == '<') {
                depth++;
            } else if (ch == '>') {
                depth--;
            }
            if (depth < 0) {
                return false;
            }
        }
        return depth == 0;
    }
}
