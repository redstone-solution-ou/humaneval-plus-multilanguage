import java.util.Arrays;

public class Solution {

    /**
     * Counts the number of boredoms in a string of words.
     *
     * <p>A boredom is a sentence that starts with the word "I", that is, with the letter
     * {@code I} followed by a space. Sentences are delimited by '.', '?' or '!', and any
     * whitespace that directly follows a delimiter is not part of the next sentence.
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
        return Arrays.stream(s.split("(?U)[.?!]\\s*"))
                .filter(sentence -> sentence.startsWith("I "))
                .count();
    }
}
