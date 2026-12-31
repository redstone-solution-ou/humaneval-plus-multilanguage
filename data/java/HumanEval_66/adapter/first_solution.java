public class Solution {

    /**
     * Returns the sum of the character codes (ASCII codes) of the uppercase
     * characters in the given string. All other characters are ignored.
     *
     * <p>Examples:
     * <pre>{@code
     * digitSum("")        // returns 0
     * digitSum("abAB")    // returns 131
     * digitSum("abcCd")   // returns 67
     * digitSum("helloE")  // returns 69
     * digitSum("woArBld") // returns 131
     * digitSum("aAaaaXa") // returns 153
     * }</pre>
     *
     * @param s the input string, possibly empty
     * @return the sum of the codes of the uppercase characters, or 0 if there are none
     */
    public static long digitSum(String s) {
        return s.codePoints()
                .filter(Character::isUpperCase)
                .asLongStream()
                .sum();
    }
}
