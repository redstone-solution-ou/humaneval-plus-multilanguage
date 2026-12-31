import java.util.Set;

public class Solution {

    private static final Set<String> EXTENSIONS = Set.of("txt", "exe", "dll");

    /**
     * Checks whether a string is a valid file name.
     *
     * <p>A file name is valid if and only if all the following conditions are met:
     * <ul>
     *   <li>It contains no more than three digits ({@code '0'}-{@code '9'}).
     *   <li>It contains exactly one dot {@code '.'}.
     *   <li>The substring before the dot is not empty, and it starts with a letter of the
     *       Latin alphabet ({@code 'a'}-{@code 'z'} or {@code 'A'}-{@code 'Z'}).
     *   <li>The substring after the dot is one of {@code "txt"}, {@code "exe"} or {@code "dll"}.
     * </ul>
     *
     * <p>The file name may contain non-ASCII text. A character is a Unicode code point, not a
     * byte or a UTF-16 code unit. Only the ASCII characters listed above count as digits and
     * as Latin letters.
     *
     * <p>Examples:
     * <pre>{@code
     * fileNameCheck("example.txt")  // => "Yes"
     * fileNameCheck("1example.dll") // => "No" (the name should start with a Latin letter)
     * }</pre>
     *
     * @param fileName the file name to check
     * @return {@code "Yes"} if the file name is valid, {@code "No"} otherwise
     */
    public static String fileNameCheck(String fileName) {
        return isValid(fileName) ? "Yes" : "No";
    }

    private static boolean isValid(String fileName) {
        int dot = fileName.indexOf('.');
        if (dot <= 0 || dot != fileName.lastIndexOf('.')) {
            return false;
        }
        if (!isLatinLetter(fileName.charAt(0))) {
            return false;
        }
        if (!EXTENSIONS.contains(fileName.substring(dot + 1))) {
            return false;
        }
        long digits = fileName.codePoints().filter(c -> c >= '0' && c <= '9').count();
        return digits <= 3;
    }

    private static boolean isLatinLetter(char c) {
        return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z');
    }
}
