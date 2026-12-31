import java.util.Locale;

public class Solution {

    /**
     * Given a string, finds out how many distinct characters (regardless of case) it consists of.
     *
     * <p>A character is a Unicode code point, not a byte or a UTF-16 unit ({@code char}).
     * Case is ignored by converting the whole string to lower case with the
     * locale-independent Unicode rules ({@link Locale#ROOT}) and counting the distinct
     * code points of the converted string.
     *
     * <pre>{@code
     * countDistinctCharacters("xyzXYZ") // returns 3
     * countDistinctCharacters("Jerry")  // returns 4
     * }</pre>
     *
     * @param string the string to examine, possibly empty
     * @return the number of distinct characters, ignoring case
     */
    public static long countDistinctCharacters(String string) {
        return string.toLowerCase(Locale.ROOT).codePoints().distinct().count();
    }
}
