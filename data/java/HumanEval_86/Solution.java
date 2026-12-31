public class Solution {

    /**
     * Returns an ordered version of the given string.
     *
     * <p>The ordered version of a string is a string where each word (words are separated by
     * spaces) is replaced by a new word whose characters are arranged in ascending order of
     * their ASCII values.
     *
     * <p>Note: the order of the words and the blank spaces in the sentence must be kept.
     *
     * <p>For example:
     * <pre>{@code
     * antiShuffle("Hi")             // returns "Hi"
     * antiShuffle("hello")          // returns "ehllo"
     * antiShuffle("Hello World!!!") // returns "Hello !!!Wdlor"
     * }</pre>
     *
     * @param s the string to reorder
     * @return the ordered version of {@code s}
     */
    public static String antiShuffle(String s) {
        StringBuilder result = new StringBuilder(s.length());
        int start = 0;
        while (true) {
            int space = s.indexOf(' ', start);
            int end = space < 0 ? s.length() : space;
            s.substring(start, end).codePoints().sorted().forEach(result::appendCodePoint);
            if (space < 0) {
                return result.toString();
            }
            result.append(' ');
            start = space + 1;
        }
    }
}
