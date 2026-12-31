public class Solution {

    /**
     * Checks whether the given string is a palindrome, that is, whether it reads
     * the same forwards and backwards.
     *
     * <pre>{@code
     * isPalindrome("")      // true
     * isPalindrome("aba")   // true
     * isPalindrome("aaaaa") // true
     * isPalindrome("zbcd")  // false
     * }</pre>
     *
     * @param text the string to check
     * @return {@code true} if {@code text} is a palindrome, {@code false} otherwise
     */
    public static boolean isPalindrome(String text) {
        // Compare code points, so that surrogate pairs count as one character.
        int[] codePoints = text.codePoints().toArray();
        for (int i = 0, j = codePoints.length - 1; i < j; i++, j--) {
            if (codePoints[i] != codePoints[j]) {
                return false;
            }
        }
        return true;
    }
}
