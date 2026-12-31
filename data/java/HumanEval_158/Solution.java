import java.util.*;

public class Solution {

    /**
     * Returns the word with the maximum number of unique characters.
     *
     * <p>The list contains different words. If several words have the maximum number of
     * unique characters, returns the one that comes first in lexicographical order.
     *
     * <pre>{@code
     * findMax(List.of("name", "of", "string"))   // returns "string"
     * findMax(List.of("name", "enam", "game"))   // returns "enam"
     * findMax(List.of("aaaaaaa", "bb", "cc"))    // returns "aaaaaaa"
     * }</pre>
     *
     * @param words a non-empty list of words
     * @return the word with the most unique characters
     */
    public static String findMax(List<String> words) {
        String best = null;
        long bestCount = -1;
        for (String word : words) {
            long count = countUniqueCharacters(word);
            if (count > bestCount || (count == bestCount && word.compareTo(best) < 0)) {
                best = word;
                bestCount = count;
            }
        }
        if (best == null) {
            throw new IllegalArgumentException("words must not be empty");
        }
        return best;
    }

    private static long countUniqueCharacters(String word) {
        return word.codePoints().distinct().count();
    }
}
