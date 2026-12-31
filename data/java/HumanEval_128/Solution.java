import java.util.OptionalLong;

public class Solution {

    /**
     * Returns the sum of the magnitudes of the integers in {@code arr}, multiplied by the
     * product of the signs of all the numbers in the array, where each sign is
     * 1, -1 or 0.
     *
     * <p>Examples:
     * <pre>{@code
     * prodSigns(new long[] {1, 2, 2, -4}) // returns OptionalLong.of(-9)
     * prodSigns(new long[] {0, 1})        // returns OptionalLong.of(0)
     * prodSigns(new long[] {})            // returns OptionalLong.empty()
     * }</pre>
     *
     * @param arr the array of integers
     * @return the sum of magnitudes multiplied by the product of the signs, or
     *     {@link OptionalLong#empty()} if {@code arr} is empty
     */
    public static OptionalLong prodSigns(long[] arr) {
        if (arr.length == 0) {
            return OptionalLong.empty();
        }
        long sum = 0;
        int sign = 1;
        for (long value : arr) {
            sum += Math.abs(value);
            sign *= Long.signum(value);
        }
        return OptionalLong.of(sign * sum);
    }
}
