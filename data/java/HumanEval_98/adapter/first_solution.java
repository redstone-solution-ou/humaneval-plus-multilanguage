public class Solution {

    /**
     * Counts the uppercase vowels ('A', 'E', 'I', 'O', 'U') at even indices of the given string.
     * Indices are 0-based.
     *
     * <p>For example:
     * <pre>{@code
     * countUpper("aBCdEf")  // returns 1
     * countUpper("abcdefg") // returns 0
     * countUpper("dBBE")    // returns 0
     * }</pre>
     *
     * @param s the string to examine
     * @return the number of uppercase vowels at even indices of {@code s}
     */
    public static long countUpper(String s) {
        long count = 0;
        int index = 0;
        // Iterate by code point, so that a supplementary character counts as one position.
        for (int i = 0; i < s.length(); index++) {
            int ch = s.codePointAt(i);
            if (index % 2 == 0 && isUppercaseVowel(ch)) {
                count++;
            }
            i += Character.charCount(ch);
        }
        return count;
    }

    private static boolean isUppercaseVowel(int ch) {
        return switch (ch) {
            case 'A', 'E', 'I', 'O', 'U' -> true;
            default -> false;
        };
    }
}
