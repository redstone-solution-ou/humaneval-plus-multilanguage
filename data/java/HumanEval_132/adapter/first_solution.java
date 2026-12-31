public class Solution {

    /**
     * Determines whether a string of square brackets contains a nested pair.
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
        // A nested valid subsequence exists exactly when "[[]]" is a subsequence.
        String pattern = "[[]]";
        int matched = 0;
        for (int i = 0; i < string.length() && matched < pattern.length(); i++) {
            if (string.charAt(i) == pattern.charAt(matched)) {
                matched++;
            }
        }
        return matched == pattern.length();
    }
}
