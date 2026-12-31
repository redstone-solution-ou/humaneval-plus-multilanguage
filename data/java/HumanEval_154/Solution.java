public class Solution {

    /**
     * Checks whether the second word, or any of its rotations, is a substring of the first word.
     *
     * <p>Examples:
     * <pre>{@code
     * cycpatternCheck("abcd", "abd")      // false
     * cycpatternCheck("hello", "ell")     // true
     * cycpatternCheck("whassup", "psus")  // false
     * cycpatternCheck("abab", "baa")      // true
     * cycpatternCheck("efef", "eeff")     // false
     * cycpatternCheck("himenss", "simen") // true
     * }</pre>
     *
     * @param a the word to search in
     * @param b the word whose rotations are searched for; the empty word is a substring of every word
     * @return {@code true} if {@code b} or any of its rotations is a substring of {@code a},
     *         {@code false} otherwise
     */
    public static boolean cycpatternCheck(String a, String b) {
        if (b.isEmpty()) {
            return true;
        }
        int n = b.length();
        if (n > a.length()) {
            return false;
        }
        String doubled = b + b;
        for (int i = 0; i < n; i++) {
            if (a.contains(doubled.substring(i, i + n))) {
                return true;
            }
        }
        return false;
    }
}
