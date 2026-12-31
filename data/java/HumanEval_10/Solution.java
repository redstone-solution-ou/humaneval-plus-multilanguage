public class Solution {

    /**
     * Tests whether the given string is a palindrome.
     *
     * @param string the string to test
     * @return {@code true} if the string reads the same in both directions
     */
    public static boolean isPalindrome(String string) {
        return new StringBuilder(string).reverse().toString().equals(string);
    }

    /**
     * Finds the shortest palindrome that begins with the supplied string.
     *
     * <p>The idea of the algorithm is simple:
     * <ul>
     *   <li>Find the longest suffix of the supplied string that is a palindrome.
     *   <li>Append to the end of the string the reverse of the prefix that comes before the
     *       palindromic suffix.
     * </ul>
     *
     * <p>Examples:
     * <pre>{@code
     * makePalindrome("")     // returns ""
     * makePalindrome("cat")  // returns "catac"
     * makePalindrome("cata") // returns "catac"
     * }</pre>
     *
     * @param string the string that the palindrome begins with
     * @return the shortest palindrome that begins with {@code string}
     */
    public static String makePalindrome(String string) {
        int start = 0;
        while (!isPalindrome(string.substring(start))) {
            start++;
        }
        return string + new StringBuilder(string.substring(0, start)).reverse();
    }
}
