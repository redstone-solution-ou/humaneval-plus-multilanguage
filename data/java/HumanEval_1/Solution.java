import java.util.ArrayList;
import java.util.List;

public class Solution {

    /**
     * Separates a string that contains multiple groups of nested parentheses into
     * one string per group, and returns the list of those groups in order.
     *
     * <p>Separate groups are balanced (each opening parenthesis is properly closed)
     * and are not nested within each other. Any spaces in the input string are ignored.
     *
     * <pre>{@code
     * separateParenGroups("( ) (( )) (( )( ))")
     *     // returns ["()", "(())", "(()())"]
     * }</pre>
     *
     * @param parenString the groups of parentheses, possibly with spaces
     * @return the list of the separate top-level groups, without spaces
     */
    public static List<String> separateParenGroups(String parenString) {
        List<String> groups = new ArrayList<>();
        StringBuilder current = new StringBuilder();
        int depth = 0;
        for (int i = 0; i < parenString.length(); i++) {
            char c = parenString.charAt(i);
            if (c == '(') {
                depth++;
                current.append(c);
            } else if (c == ')') {
                depth--;
                current.append(c);
                if (depth == 0) {
                    groups.add(current.toString());
                    current.setLength(0);
                }
            }
        }
        return groups;
    }
}
