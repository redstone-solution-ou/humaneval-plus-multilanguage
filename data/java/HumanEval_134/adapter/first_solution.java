public class Solution {

    /**
     * Returns {@code true} if the last character of the given string is an
     * alphabetical character (an English letter, {@code a-z} or {@code A-Z})
     * and is not a part of a word, and {@code false} otherwise.
     *
     * <p>Note: a "word" is a group of characters separated by spaces.
     *
     * <p>Examples:
     * <pre>{@code
     * checkIfLastCharIsALetter("apple pie")   // false
     * checkIfLastCharIsALetter("apple pi e")  // true
     * checkIfLastCharIsALetter("apple pi e ") // false
     * checkIfLastCharIsALetter("")            // false
     * }</pre>
     *
     * @param txt the string to check
     * @return whether the last character is a letter that stands on its own
     */
    public static boolean checkIfLastCharIsALetter(String txt) {
        int n = txt.length();
        if (n == 0 || !isEnglishLetter(txt.charAt(n - 1))) {
            return false;
        }
        return n == 1 || txt.charAt(n - 2) == ' ';
    }

    private static boolean isEnglishLetter(char c) {
        return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z');
    }
}
