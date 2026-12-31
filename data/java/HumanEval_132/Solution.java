public class Solution {

    /**
     * Determines whether a string of square brackets has a valid nested subsequence.
     *
     * <p>The input contains only the characters {@code '['} and {@code ']'}. The method returns
     * {@code true} if and only if there is a valid subsequence of brackets where at least one
     * bracket in the subsequence is nested.
     *
     * <pre>{@code
     * isNested("[[]]")         // true
     * isNested("[]]]]]]][[[[[]") // false
     * isNested("[][]")         // false
     * isNested("[]")           // false
     * isNested("[[][]]")       // true
     * isNested("[[]][[")       // true
     * }</pre>
     *
     * @param string a string that contains only square brackets
     * @return {@code true} if a valid subsequence has at least one nested bracket,
     *     {@code false} otherwise
     */
    public static boolean isNested(String string) {
        // A subsequence need not be contiguous: the answer is true exactly when "[[]]"
        // is a subsequence, that is, two closing brackets follow the second opening one.
        int first = string.indexOf('[');
        if (first < 0) {
            return false;
        }
        int second = string.indexOf('[', first + 1);
        if (second < 0) {
            return false;
        }
        int closing = 0;
        for (int i = second + 1; i < string.length(); i++) {
            if (string.charAt(i) == ']') {
                closing++;
            }
        }
        return closing >= 2;
    }
}
