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
     *   <li>The substring before the dot is not empty, and it starts with a letter from
     *       the Latin alphabet ({@code 'a'}-{@code 'z'} and {@code 'A'}-{@code 'Z'}).
     *   <li>The substring after the dot is one of {@code "txt"}, {@code "exe"} or {@code "dll"}.
     * </ul>
     *
     * <p>A character is a Unicode code point, not a byte or a UTF-16 code unit.
     *
     * <p>Examples:
     * <pre>{@code
     * fileNameCheck("example.txt")  // => "Yes"
     * fileNameCheck("1example.dll") // => "No" (the name should start with a Latin alphabet letter)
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
        char first = fileName.charAt(0);
        if (!((first >= 'a' && first <= 'z') || (first >= 'A' && first <= 'Z'))) {
            return false;
        }
        if (!EXTENSIONS.contains(fileName.substring(dot + 1))) {
            return false;
        }
        long digits = fileName.chars().filter(ch -> ch >= '0' && ch <= '9').count();
        return digits <= 3;
    }
}
