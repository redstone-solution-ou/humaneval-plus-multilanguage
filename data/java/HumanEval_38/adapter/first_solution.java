public class Solution {

    /**
     * Returns the string encoded by cycling groups of three characters.
     *
     * <p>The string is split into consecutive groups of three characters, and the first
     * character of each group moves to the end of the group. A last group of fewer than
     * three characters stays unchanged.
     *
     * @param s the string to encode
     * @return the encoded string
     */
    public static String encodeCyclic(String s) {
        StringBuilder encoded = new StringBuilder(s.length());
        for (int i = 0; i < s.length(); i += 3) {
            // Split the string into groups, each of length 3 (the last one may be shorter).
            String group = s.substring(i, Math.min(i + 3, s.length()));
            // Cycle the characters of the group, unless it has fewer than 3 characters.
            if (group.length() == 3) {
                encoded.append(group, 1, 3).append(group.charAt(0));
            } else {
                encoded.append(group);
            }
        }
        return encoded.toString();
    }

    /**
     * Takes as input a string encoded with {@link #encodeCyclic(String)} and returns the
     * decoded string.
     *
     * @param s the encoded string
     * @return the decoded string
     */
    public static String decodeCyclic(String s) {
        StringBuilder decoded = new StringBuilder(s.length());
        int i = 0;
        for (; i + 3 <= s.length(); i += 3) {
            // The last character of an encoded group is the first one of the original group.
            decoded.append(s.charAt(i + 2)).append(s, i, i + 2);
        }
        // A last group of fewer than 3 characters was not changed by the encoding.
        return decoded.append(s, i, s.length()).toString();
    }
}
