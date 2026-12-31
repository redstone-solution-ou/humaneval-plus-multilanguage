public class Solution {

    /**
     * Determines whether it is possible to exchange elements between two arrays
     * of numbers so that {@code lst1} becomes an array of only even numbers.
     *
     * <p>There is no limit on the number of elements exchanged between
     * {@code lst1} and {@code lst2}.
     *
     * <p>Examples:
     * <pre>{@code
     * exchange(new long[] {1, 2, 3, 4}, new long[] {1, 2, 3, 4}) // returns "YES"
     * exchange(new long[] {1, 2, 3, 4}, new long[] {1, 5, 3, 4}) // returns "NO"
     * }</pre>
     *
     * @param lst1 the array that must end up with only even numbers; assumed to be non-empty
     * @param lst2 the array to exchange elements with; assumed to be non-empty
     * @return {@code "YES"} if exchanges can make all the elements of {@code lst1} even,
     *         {@code "NO"} otherwise
     */
    public static String exchange(long[] lst1, long[] lst2) {
        int evens = countEvens(lst1) + countEvens(lst2);
        return evens >= lst1.length ? "YES" : "NO";
    }

    private static int countEvens(long[] values) {
        int count = 0;
        for (long value : values) {
            if (value % 2 == 0) {
                count++;
            }
        }
        return count;
    }
}
