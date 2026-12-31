import java.util.*;

public class Solution {

    /**
     * Returns the words of a sentence whose lengths are prime numbers.
     *
     * <p>The sentence contains some words separated by a space. The result contains
     * the words of the original sentence whose lengths are prime numbers, separated
     * by a space, in the same order as in the original sentence.
     *
     * <p>Example 1:
     * <pre>{@code
     * wordsInSentence("This is a test") // returns "is"
     * }</pre>
     *
     * <p>Example 2:
     * <pre>{@code
     * wordsInSentence("lets go for swimming") // returns "go for"
     * }</pre>
     *
     * <p>Constraints:
     * <ul>
     *   <li>{@code 1 <= sentence.length() <= 100}
     *   <li>{@code sentence} contains only letters and the spaces between the words
     * </ul>
     *
     * @param sentence the words, separated by a space
     * @return the words whose lengths are prime, separated by a space, or an empty
     *     string if there are none
     */
    public static String wordsInSentence(String sentence) {
        StringJoiner result = new StringJoiner(" ");
        for (String word : sentence.split("\\s+")) {
            if (isPrime(word.length())) {
                result.add(word);
            }
        }
        return result.toString();
    }

    private static boolean isPrime(int n) {
        if (n < 2) {
            return false;
        }
        for (int d = 2; d * d <= n; d++) {
            if (n % d == 0) {
                return false;
            }
        }
        return true;
    }
}
