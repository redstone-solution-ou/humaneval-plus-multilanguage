import java.util.Map;

public class Solution {

    /**
     * Returns {@code true} if all keys of the given map are strings in lower case,
     * or all keys are strings in upper case, and {@code false} otherwise.
     *
     * <p>The method returns {@code false} if the given map is empty. The keys may be
     * of any type, and a key that is not a {@code String} makes the result {@code false}.
     *
     * <p>A string is in lower (upper) case if it contains at least one letter and all of
     * its letters are lower (upper) case. Other characters, such as digits, spaces and
     * underscores, are ignored.
     *
     * <p>Examples:
     * <pre>{@code
     * checkDictCase(Map.of("a", "apple", "b", "banana"))                    // true
     * checkDictCase(Map.of("a", "apple", "A", "banana", "B", "banana"))     // false
     * checkDictCase(Map.of("a", "apple", 8, "banana"))                      // false
     * checkDictCase(Map.of("Name", "John", "Age", "36", "City", "Houston")) // false
     * checkDictCase(Map.of("STATE", "NC", "ZIP", "12345"))                  // true
     * }</pre>
     *
     * @param dict the map whose keys are checked
     * @return whether the keys are all lower case strings or all upper case strings
     */
    public static boolean checkDictCase(Map<?, ?> dict) {
        if (dict.isEmpty()) {
            return false;
        }
        return dict.keySet().stream().allMatch(key -> key instanceof String s && isLower(s))
                || dict.keySet().stream().allMatch(key -> key instanceof String s && isUpper(s));
    }

    private static boolean isLower(String s) {
        return s.codePoints().anyMatch(Character::isLowerCase)
                && s.codePoints().noneMatch(cp -> Character.isUpperCase(cp) || Character.isTitleCase(cp));
    }

    private static boolean isUpper(String s) {
        return s.codePoints().anyMatch(Character::isUpperCase)
                && s.codePoints().noneMatch(cp -> Character.isLowerCase(cp) || Character.isTitleCase(cp));
    }
}
