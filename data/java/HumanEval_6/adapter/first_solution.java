import java.util.*;

public class Solution {

    /**
     * Returns the deepest level of nesting of each group of parentheses in the given string.
     *
     * <p>The input holds multiple groups of nested parentheses, separated by spaces. For
     * example, {@code (()())} has a maximum of two levels of nesting, while {@code ((()))}
     * has three.
     *
     * <pre>{@code
     * parseNestedParens("(()()) ((())) () ((())()())") // returns [2, 3, 1, 3]
     * }</pre>
     *
     * @param parenString the groups of nested parentheses, separated by spaces
     * @return the maximum nesting depth of each group, in the order of the groups; an empty
     *     list if there are no groups
     */
    public static List<Long> parseNestedParens(String parenString) {
        List<Long> depths = new ArrayList<>();
        for (String group : parenString.split(" ")) {
            if (!group.isEmpty()) {
                depths.add(maxDepth(group));
            }
        }
        return depths;
    }

    private static long maxDepth(String group) {
        long depth = 0;
        long max = 0;
        for (int i = 0; i < group.length(); i++) {
            if (group.charAt(i) == '(') {
                depth++;
                max = Math.max(max, depth);
            } else {
                depth--;
            }
        }
        return max;
    }
}
