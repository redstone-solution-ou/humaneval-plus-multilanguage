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
     * contains no space, it is split on commas {@code ','} instead. If it contains no comma
     * either, the result is the number of lower-case letters with an odd position in the
     * alphabet, where 'a' has position 0, 'b' has position 1, ... and 'z' has position 25.
     *
     * <p>Only the space character {@code ' '} decides whether the text is split on whitespace.
     * Once a text is split (on whitespace or on commas), any run of whitespace characters
     * separates words too, and empty words are never part of the result.
     *
     * <p>Examples:
     * <pre>{@code
     * splitWords("Hello world!")  // returns new Words(List.of("Hello", "world!"))
     * splitWords("Hello,world!")  // returns new Words(List.of("Hello", "world!"))
     * splitWords("abcdef")        // returns new OddLetterCount(3)
     * }</pre>
     *
     * @param txt the text to split
     * @return a {@link Words} if the text contains a space or a comma, otherwise an
     *     {@link OddLetterCount}
     */
    public static SplitResult splitWords(String txt) {
        if (txt.contains(" ")) {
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

    private static List<String> splitOnWhitespace(String text) {
        return Arrays.stream(text.split("(?U)\\s+"))
                .filter(word -> !word.isEmpty())
                .toList();
    }
}
