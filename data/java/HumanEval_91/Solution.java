import java.util.Arrays;

public class Solution {

    /**
     * Counts the number of boredoms in a string of words.
     *
     * <p>A boredom is a sentence that starts with the word "I", that is, with the letter
     * {@code I} followed by a space. Sentences are delimited by '.', '?' or '!', and the
     * whitespace at the start and at the end of a sentence is not part of the sentence.
     *
     * <p>For example:
     * <pre>{@code
     * isBored("Hello world") // returns 0
     * isBored("The sky is blue. The sun is shining. I love this weather") // returns 1
     * }</pre>
     *
     * @param s the string of words
     * @return the number of boredoms in {@code s}
     */
    public static long isBored(String s) {
        return Arrays.stream(s.split("[.?!]"))
                .map(Solution::trim)
                .filter(sentence -> sentence.startsWith("I "))
                .count();
    }

    private static boolean isSpace(char ch) {
        return Character.isWhitespace(ch) || Character.isSpaceChar(ch) || ch == '\u0085';
    }

    private static String trim(String text) {
        int start = 0;
        int end = text.length();
        while (start < end && isSpace(text.charAt(start))) {
            start++;
        }
        while (end > start && isSpace(text.charAt(end - 1))) {
            end--;
        }
        return text.substring(start, end);
    }
}
