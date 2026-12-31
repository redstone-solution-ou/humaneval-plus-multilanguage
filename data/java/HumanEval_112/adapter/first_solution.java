public class Solution {

    /**
     * The result of {@link #reverseDelete(String, String)}.
     *
     * @param text         the string that remains after the deletion
     * @param isPalindrome whether {@code text} is a palindrome
     */
    public record Result(String text, boolean isPalindrome) {
    }

    /**
     * Deletes all the characters in {@code s} that are equal to any character in {@code c},
     * then checks whether the resulting string is a palindrome.
     *
     * <p>A string is called a palindrome if it reads the same backward as forward.
     *
     * <p>Examples:
     * <pre>{@code
     * reverseDelete("abcde", "ae")     // returns new Result("bcd", false)
     * reverseDelete("abcdef", "b")     // returns new Result("acdef", false)
     * reverseDelete("abcdedcba", "ab") // returns new Result("cdedc", true)
     * }</pre>
     *
     * @param s the string to delete characters from
     * @param c the characters to delete
     * @return the resulting string, and whether it is a palindrome
     */
    public static Result reverseDelete(String s, String c) {
        int[] kept = s.codePoints().filter(ch -> c.indexOf(ch) < 0).toArray();
        return new Result(new String(kept, 0, kept.length), isPalindrome(kept));
    }

    private static boolean isPalindrome(int[] codePoints) {
        for (int i = 0, j = codePoints.length - 1; i < j; i++, j--) {
            if (codePoints[i] != codePoints[j]) {
                return false;
            }
        }
        return true;
    }
}
