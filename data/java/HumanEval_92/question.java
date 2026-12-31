public class Solution {

    /**
     * Takes three numbers and returns {@code true} if all of them are integers and
     * one of them is equal to the sum of the other two. Returns {@code false} in
     * any other case.
     *
     * <p>Each argument is an {@link Integer}, a {@link Long} or a {@link Double}.
     * A number counts as an integer only if it is an {@code Integer} or a
     * {@code Long}: a {@code Double} is never an integer, even if it has no
     * fractional part (for example {@code 3.0}). The integers can take any value of
     * the {@code long} range, and the sums are the exact mathematical sums, with no
     * wrap-around on overflow.
     *
     * <p>Examples:
     * <pre>{@code
     * anyInt(5, 2, 7)        // true
     * anyInt(3, 2, 2)        // false
     * anyInt(3, -2, 1)       // true
     * anyInt(3.6, -2.2, 2)   // false
     * }</pre>
     *
     * @param x the first number
     * @param y the second number
     * @param z the third number
     * @return {@code true} if all the numbers are integers and one of them is the sum
     *         of the other two, {@code false} otherwise
     */
    public static boolean anyInt(Number x, Number y, Number z) {
        throw new UnsupportedOperationException("not implemented");
    }
}
