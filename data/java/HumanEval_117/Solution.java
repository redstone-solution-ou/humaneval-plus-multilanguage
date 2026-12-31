import java.util.*;

public class Solution {

    /**
     * Returns all words of the string {@code s} that contain exactly {@code n} consonants,
     * in the order in which these words appear in {@code s}.
     *
     * <p>If the string {@code s} is empty, the result is an empty list.
     *
     * <p>Note: you may assume that the input string contains only letters and spaces.
     *
     * <p>Examples:
     * <pre>{@code
     * selectWords("Mary had a little lamb", 4) ==> ["little"]
     * selectWords("Mary had a little lamb", 3) ==> ["Mary", "lamb"]
     * selectWords("simple white space", 2) ==> []
     * selectWords("Hello world", 4) ==> ["world"]
     * selectWords("Uncle sam", 3) ==> ["Uncle"]
     * }</pre>
     *
     * @param s the input string, made of letters and spaces
     * @param n the exact number of consonants, a natural number
     * @return the list of the matching words, in order of appearance
     */
    public static List<String> selectWords(String s, long n) {
        List<String> result = new ArrayList<>();
        for (String word : s.split("\\s+")) {
            if (!word.isEmpty() && countConsonants(word) == n) {
                result.add(word);
            }
        }
        return result;
    }

    private static long countConsonants(String word) {
        return word.chars().filter(ch -> "aeiouAEIOU".indexOf(ch) < 0).count();
    }
}
