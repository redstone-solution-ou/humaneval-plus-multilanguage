public class Solution {

    /**
     * The sum and the product of a sequence of integers.
     *
     * @param sum     the sum of the integers
     * @param product the product of the integers
     */
    public record SumProduct(long sum, long product) {
    }

    /**
     * Returns the sum and the product of all the integers in an array.
     *
     * <p>The sum of an empty array is 0, and its product is 1. The sum and the product
     * are assumed to fit in a {@code long}.
     *
     * <p>Examples:
     * <pre>{@code
     * sumProduct(new long[] {})           // returns SumProduct[sum=0, product=1]
     * sumProduct(new long[] {1, 2, 3, 4}) // returns SumProduct[sum=10, product=24]
     * }</pre>
     *
     * @param numbers the integers to add and to multiply
     * @return the sum and the product of {@code numbers}
     */
    public static SumProduct sumProduct(long[] numbers) {
        long sum = 0;
        long product = 1;
        for (long number : numbers) {
            sum += number;
            product *= number;
        }
        return new SumProduct(sum, product);
    }
}
