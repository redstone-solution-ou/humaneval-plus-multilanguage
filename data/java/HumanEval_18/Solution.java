public class Solution {

    /**
     * Finds how many times a given substring can be found in the original string.
     * Overlapping occurrences are counted.
     *
     * <pre>{@code
     * howManyTimes("", "a")      // returns 0
     * howManyTimes("aaa", "a")   // returns 3
     * howManyTimes("aaaa", "aa") // returns 3
     * }</pre>
     *
     * @param string    the string to search in
     * @param substring the substring to look for
     * @return the number of occurrences of {@code substring} in {@code string},
     *         including overlapping ones
     */
    public static long howManyTimes(String string, String substring) {
        long count = 0;
        int lastStart = string.length() - substring.length();
        for (int i = 0; i <= lastStart; i++) {
            if (string.startsWith(substring, i)) {
                count++;
            }
        }
        return count;
    }
}
