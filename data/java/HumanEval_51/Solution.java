public class Solution {

    /**
     * Returns the given string without its vowels. The vowels are the letters
     * a, e, i, o and u, in lower case and in upper case.
     *
     * <pre>{@code
     * removeVowels("")                 // returns ""
     * removeVowels("abcdef\nghijklm")  // returns "bcdf\nghjklm"
     * removeVowels("abcdef")           // returns "bcdf"
     * removeVowels("aaaaa")            // returns ""
     * removeVowels("aaBAA")            // returns "B"
     * removeVowels("zbcd")             // returns "zbcd"
     * }</pre>
     *
     * @param text the string to remove the vowels from
     * @return the string without vowels
     */
    public static String removeVowels(String text) {
        StringBuilder result = new StringBuilder(text.length());
        for (int i = 0; i < text.length(); i++) {
            char ch = text.charAt(i);
            if (!isVowel(ch)) {
                result.append(ch);
            }
        }
        return result.toString();
    }

    private static boolean isVowel(char ch) {
        return "aeiouAEIOU".indexOf(ch) >= 0;
    }
}
