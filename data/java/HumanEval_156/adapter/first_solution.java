public class Solution {

    private static final int[] VALUES = {1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1};
    private static final String[] SYMBOLS = {
        "m", "cm", "d", "cd", "c", "xc", "l", "xl", "x", "ix", "v", "iv", "i"
    };

    /**
     * Returns the Roman numeral equivalent of a positive integer, in lowercase.
     *
     * <p>Restrictions: {@code 1 <= number <= 1000}
     *
     * <p>Examples:
     * <pre>{@code
     * intToMiniRoman(19)  // returns "xix"
     * intToMiniRoman(152) // returns "clii"
     * intToMiniRoman(426) // returns "cdxxvi"
     * }</pre>
     *
     * @param number the integer to convert, between 1 and 1000 inclusive
     * @return the lowercase Roman numeral for {@code number}
     */
    public static String intToMiniRoman(long number) {
        StringBuilder roman = new StringBuilder();
        long remaining = number;
        for (int i = 0; i < VALUES.length; i++) {
            while (remaining >= VALUES[i]) {
                roman.append(SYMBOLS[i]);
                remaining -= VALUES[i];
            }
        }
        return roman.toString();
    }
}
