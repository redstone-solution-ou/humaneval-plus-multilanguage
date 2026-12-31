public class Solution {

    /**
     * Given a positive integer {@code n}, you have to make a pile of {@code n} levels of stones.
     *
     * <p>The first level has {@code n} stones.
     * The number of stones in the next level is:
     * <ul>
     *   <li>the next odd number if {@code n} is odd.</li>
     *   <li>the next even number if {@code n} is even.</li>
     * </ul>
     *
     * <p>Examples:
     * <pre>{@code
     * makeAPile(3) returns [3, 5, 7]
     * }</pre>
     *
     * @param n the number of levels, and the number of stones in the first level
     * @return the number of stones in each level, as an array where the element at index
     *         {@code i} represents the number of stones in the level {@code (i + 1)}
     */
    public static long[] makeAPile(long n) {
        long[] levels = new long[Math.toIntExact(n)];
        for (int i = 0; i < levels.length; i++) {
            levels[i] = n + 2L * i;
        }
        return levels;
    }
}
