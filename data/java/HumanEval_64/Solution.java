public class Solution {

    /**
     * Returns the number of vowels in the given word.
     *
     * <p>The vowels are 'a', 'e', 'i', 'o' and 'u', in lower case or upper case.
     * The letter 'y' (or 'Y') is also a vowel, but only when it is at the end of
     * the word.
     *
     * <p>Examples:
     * <pre>{@code
     * vowelsCount("abcde") // returns 2
     * vowelsCount("ACEDY") // returns 3
     * }</pre>
     *
     * @param word the word to examine
     * @return the number of vowels in {@code word}
     */
    public static long vowelsCount(String word) {
        long count = word.chars().filter(ch -> "aeiouAEIOU".indexOf(ch) >= 0).count();
        if (word.endsWith("y") || word.endsWith("Y")) {
            count++;
        }
        return count;
    }
}
