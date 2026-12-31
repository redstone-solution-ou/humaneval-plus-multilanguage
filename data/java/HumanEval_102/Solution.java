public class Solution {

    /**
     * Returns the biggest even integer in the range {@code [x, y]}, inclusive.
     * If there is no such number, returns {@code -1}.
     *
     * <p>For example:
     * <pre>{@code
     * chooseNum(12, 15) == 14
     * chooseNum(13, 12) == -1
     * }</pre>
     *
     * @param x the lower bound of the range, a positive number
     * @param y the upper bound of the range, a positive number
     * @return the biggest even integer in the range, or {@code -1} if there is none
     */
    public static long chooseNum(long x, long y) {
        long candidate = y % 2 == 0 ? y : y - 1;
        return candidate >= x ? candidate : -1;
    }
}
