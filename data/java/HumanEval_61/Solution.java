public class Solution {

    /**
     * Checks whether a string of brackets is correctly balanced.
     *
     * <p>{@code brackets} is a string of {@code '('} and {@code ')'} characters.
     *
     * <pre>{@code
     * correctBracketing("(")      // false
     * correctBracketing("()")     // true
     * correctBracketing("(()())") // true
     * correctBracketing(")(()")   // false
     * }</pre>
     *
     * @param brackets a string of {@code '('} and {@code ')'}
     * @return {@code true} if every opening bracket has a corresponding closing bracket,
     *         {@code false} otherwise
     */
    public static boolean correctBracketing(String brackets) {
        int depth = 0;
        for (int i = 0; i < brackets.length(); i++) {
            char c = brackets.charAt(i);
            if (c == '(') {
                depth++;
            } else if (c == ')') {
                depth--;
                if (depth < 0) {
                    return false;
                }
            }
        }
        return depth == 0;
    }
}
