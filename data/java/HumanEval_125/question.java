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
        throw new UnsupportedOperationException("not implemented");
    }
}
