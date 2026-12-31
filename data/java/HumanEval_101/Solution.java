import java.util.ArrayList;
import java.util.List;

public class Solution {

    /**
     * Splits a string of words separated by commas or spaces into its words.
     *
     * <p>Any whitespace character counts as a space. A run of consecutive separators
     * acts as a single separator, so the result never contains empty words. If the
     * string has no words, the result is an empty list.
     *
     * <p>For example:
     * <pre>{@code
     * wordsString("Hi, my name is John") // returns ["Hi", "my", "name", "is", "John"]
     * wordsString("One, two, three, four, five, six") // returns ["One", "two", "three", "four", "five", "six"]
     * }</pre>
     *
     * @param s the string of words separated by commas or spaces
     * @return the list of the words, in order of appearance
     */
    public static List<String> wordsString(String s) {
        List<String> words = new ArrayList<>();
        int start = -1;
        for (int i = 0; i < s.length(); i++) {
            if (isSeparator(s.charAt(i))) {
                if (start >= 0) {
                    words.add(s.substring(start, i));
                    start = -1;
                }
            } else if (start < 0) {
                start = i;
            }
        }
        if (start >= 0) {
            words.add(s.substring(start));
        }
        return words;
    }

    private static boolean isSeparator(char ch) {
        return ch == ','
                || Character.isWhitespace(ch)
                || Character.isSpaceChar(ch)
                || ch == 0x85; // NEL (next line)
    }
}
