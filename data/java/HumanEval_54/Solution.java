import java.util.Set;
import java.util.stream.Collectors;

public class Solution {

    /**
     * Checks whether two words are made up of the same set of characters,
     * regardless of the order and the number of occurrences of each character.
     *
     * <pre>{@code
     * sameChars("eabcdzzzz", "dddzzzzzzzddeddabc") // true
     * sameChars("abcd", "dddddddabc")              // true
     * sameChars("dddddddabc", "abcd")              // true
     * sameChars("eabcd", "dddddddabc")             // false
     * sameChars("abcd", "dddddddabce")             // false
     * sameChars("eabcdzzzz", "dddzzzzzzzddddabc")  // false
     * }</pre>
     *
     * @param s0 the first word
     * @param s1 the second word
     * @return {@code true} if every character of each word also occurs in the other word,
     *         {@code false} otherwise
     */
    public static boolean sameChars(String s0, String s1) {
        return charSet(s0).equals(charSet(s1));
    }

    private static Set<Integer> charSet(String s) {
        return s.codePoints().boxed().collect(Collectors.toSet());
    }
}
