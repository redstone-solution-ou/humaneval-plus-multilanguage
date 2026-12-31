public class Solution {

    /**
     * Returns {@code true} if the length of the given string is a prime number,
     * or {@code false} otherwise. The length is the number of characters, counted
     * as Unicode code points.
     *
     * <p>Examples:
     * <pre>{@code
     * primeLength("Hello") == true
     * primeLength("abcdcba") == true
     * primeLength("kittens") == true
     * primeLength("orange") == false
     * }</pre>
     *
     * @param string the string to check
     * @return {@code true} if the length of the string is prime, {@code false} otherwise
     */
    public static boolean primeLength(String string) {
        int length = string.codePointCount(0, string.length());
        if (length < 2) {
            return false;
        }
        for (int divisor = 2; (long) divisor * divisor <= length; divisor++) {
            if (length % divisor == 0) {
                return false;
            }
        }
        return true;
    }
}
