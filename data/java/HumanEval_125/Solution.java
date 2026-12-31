import java.util.*;

public class Solution {

    /** The result of {@link #splitWords}: either a list of words or a letter count. */
    public sealed interface SplitResult permits Words, OddLetterCount {}

    /** The words of a text that was split. */
    public record Words(List<String> words) implements SplitResult {}

    /** The number of lower-case letters with an odd position in the alphabet. */
    public record OddLetterCount(long count) implements SplitResult {}

    /**
     * Splits a string of words on whitespace and returns the list of words. If the text
     * contains no whitespace, it is split on commas {@code ','} instead. If it contains no comma
     * either, the result is the number of lower-case letters with an odd position in the
     * alphabet, where 'a' has position 0, 'b' has position 1, ... and 'z' has position 25.
     *
     * <p>Examples:
     * <pre>{@code
     * splitWords("Hello world!")  // returns new Words(List.of("Hello", "world!"))
     * splitWords("Hello,world!")  // returns new Words(List.of("Hello", "world!"))
     * splitWords("abcdef")        // returns new OddLetterCount(3)
     * }</pre>
     *
     * @param txt the text to split
     * @return a {@link Words} if the text contains whitespace or a comma, otherwise an
     *     {@link OddLetterCount}
     */
    public static SplitResult splitWords(String txt) {
        if (txt.chars().anyMatch(ch -> ch == ' ' || ch == '\n' || ch == '\r' || ch == '\t')) {
            return new Words(splitOnWhitespace(txt));
        }
        if (txt.contains(",")) {
            return new Words(splitOnWhitespace(txt.replace(',', ' ')));
        }
        long count = txt.chars()
                .filter(ch -> ch >= 'a' && ch <= 'z' && (ch - 'a') % 2 == 1)
                .count();
        return new OddLetterCount(count);
    }

    private static boolean isSpace(char ch) {
        return Character.isWhitespace(ch) || Character.isSpaceChar(ch) || ch == '\u0085';
    }

    private static List<String> splitOnWhitespace(String text) {
        List<String> words = new ArrayList<>();
        int start = -1;
        for (int i = 0; i <= text.length(); i++) {
            boolean space = i == text.length() || isSpace(text.charAt(i));
            if (space && start >= 0) {
                words.add(text.substring(start, i));
                start = -1;
            } else if (!space && start < 0) {
                start = i;
            }
        }
        return List.copyOf(words);
    }
}
