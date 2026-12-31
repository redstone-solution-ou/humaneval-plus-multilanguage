public class Solution {

    /**
     * You are given a word. Your task is to find the closest vowel that stands between
     * two consonants from the right side of the word (case sensitive).
     *
     * <p>Vowels at the beginning and at the end of the word don't count. Return an empty
     * string if you didn't find any vowel that meets the above condition.
     *
     * <p>You may assume that the given string contains English letters only.
     *
     * <p>Examples:
     * <pre>{@code
     * getClosestVowel("yogurt") // returns "u"
     * getClosestVowel("FULL")   // returns "U"
     * getClosestVowel("quick")  // returns ""
     * getClosestVowel("ab")     // returns ""
     * }</pre>
     *
     * @param word the word to search, made of English letters only
     * @return the closest vowel from the right that stands between two consonants, as a
     *     one-letter string, or an empty string if there is none
     */
    public static String getClosestVowel(String word) {
        for (int i = word.length() - 2; i > 0; i--) {
            if (isVowel(word.charAt(i))
                    && !isVowel(word.charAt(i - 1))
                    && !isVowel(word.charAt(i + 1))) {
                return String.valueOf(word.charAt(i));
            }
        }
        return "";
    }

    private static boolean isVowel(char c) {
        return "aeiouAEIOU".indexOf(c) >= 0;
    }
}
