import java.math.BigInteger;

public class Solution {

    /**
     * Transforms the entries of an array of integers according to their (zero-based) indexes
     * and returns the sum of all the resulting entries.
     *
     * <ul>
     *   <li>An entry whose index is a multiple of 3 is squared.</li>
     *   <li>An entry whose index is a multiple of 4 and not a multiple of 3 is cubed.</li>
     *   <li>An entry whose index is not a multiple of 3 or 4 is left unchanged.</li>
     * </ul>
     *
     * <p>The squares, the cubes and the sum may exceed the range of {@code long}, so the result
     * is a {@link BigInteger}. The input array is not modified.
     *
     * <p>Examples:
     * <pre>{@code
     * sumSquares(new long[] {1, 2, 3})            // returns 6
     * sumSquares(new long[] {})                   // returns 0
     * sumSquares(new long[] {-1, -5, 2, -1, -5})  // returns -126
     * }</pre>
     *
     * @param numbers the integers to transform and sum
     * @return the exact sum of the transformed entries, or 0 if the array is empty
     */
    public static BigInteger sumSquares(long[] numbers) {
        BigInteger sum = BigInteger.ZERO;
        for (int i = 0; i < numbers.length; i++) {
            BigInteger value = BigInteger.valueOf(numbers[i]);
            if (i % 3 == 0) {
                value = value.pow(2);
            } else if (i % 4 == 0) {
                value = value.pow(3);
            }
            sum = sum.add(value);
        }
        return sum;
    }
}
