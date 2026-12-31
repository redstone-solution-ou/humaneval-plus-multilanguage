import java.util.Locale;

public class Solution {

    /**
     * Flips the case of each character of the given string: lowercase characters become
     * uppercase, and uppercase characters become lowercase. All other characters are
     * left unchanged.
     *
     * <p>A character is a Unicode code point, not a byte or a UTF-16 unit. The conversion uses
     * the full, locale-independent Unicode case mappings, so one character can become several
     * characters: for example, {@code "ß"} becomes {@code "SS"}. An uppercase sigma {@code 'Σ'}
     * becomes the final form {@code 'ς'} at the end of a word (the Unicode Final_Sigma
     * condition, evaluated on the input string), and {@code 'σ'} elsewhere.
     *
     * <pre>{@code
     * flipCase("Hello") // returns "hELLO"
     * }</pre>
     *
     * @param string the string to convert
     * @return the string with the case of its characters flipped
     */
    public static String flipCase(String string) {
        int[] codePoints = string.codePoints().toArray();
        StringBuilder result = new StringBuilder(string.length());
        for (int i = 0; i < codePoints.length; i++) {
            int cp = codePoints[i];
            if (cp == 0x3A3) {
                result.appendCodePoint(isFinalSigma(codePoints, i) ? 0x3C2 : 0x3C3);
            } else if (Character.isUpperCase(cp)) {
                result.append(Character.toString(cp).toLowerCase(Locale.ROOT));
            } else if (Character.isLowerCase(cp)) {
                result.append(Character.toString(cp).toUpperCase(Locale.ROOT));
            } else {
                result.appendCodePoint(cp);
            }
        }
        return result.toString();
    }

    private static boolean isFinalSigma(int[] codePoints, int index) {
        int before = index - 1;
        while (before >= 0 && isCaseIgnorable(codePoints[before])) {
            before--;
        }
        if (before < 0 || !isCased(codePoints[before])) {
            return false;
        }
        int after = index + 1;
        while (after < codePoints.length && isCaseIgnorable(codePoints[after])) {
            after++;
        }
        return after == codePoints.length || !isCased(codePoints[after]);
    }

    private static boolean isCased(int cp) {
        return Character.isUpperCase(cp) || Character.isLowerCase(cp) || Character.isTitleCase(cp);
    }

    private static boolean isCaseIgnorable(int cp) {
        switch (Character.getType(cp)) {
            case Character.NON_SPACING_MARK:
            case Character.ENCLOSING_MARK:
            case Character.FORMAT:
            case Character.MODIFIER_LETTER:
            case Character.MODIFIER_SYMBOL:
                return true;
            default:
                break;
        }
        // Word_Break = MidLetter, MidNumLet or Single_Quote
        switch (cp) {
            case 0x0027:
            case 0x002E:
            case 0x003A:
            case 0x00B7:
            case 0x0387:
            case 0x055F:
            case 0x05F4:
            case 0x2018:
            case 0x2019:
            case 0x2024:
            case 0x2027:
            case 0xFE13:
            case 0xFE52:
            case 0xFE55:
            case 0xFF07:
            case 0xFF0E:
            case 0xFF1A:
                return true;
            default:
                return false;
        }
    }
}
