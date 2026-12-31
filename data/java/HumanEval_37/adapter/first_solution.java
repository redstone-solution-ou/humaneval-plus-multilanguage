import java.util.*;

public class Solution {

    /**
     * Returns a new array that is identical to {@code numbers} at the odd indices,
     * while its values at the even indices are the values of {@code numbers} at the
     * even indices, sorted in ascending order. Indices are zero-based, and the input
     * array is not modified.
     *
     * <pre>{@code
     * sortEven(new long[] {1, 2, 3})    // returns [1, 2, 3]
     * sortEven(new long[] {5, 6, 3, 4}) // returns [3, 6, 5, 4]
     * }</pre>
     *
     * @param numbers the input array, possibly empty
     * @return a new array with the values at the even indices sorted
     */
    public static long[] sortEven(long[] numbers) {
        long[] evens = new long[(numbers.length + 1) / 2];
        for (int i = 0; i < evens.length; i++) {
            evens[i] = numbers[2 * i];
        }
        Arrays.sort(evens);

        long[] result = numbers.clone();
        for (int i = 0; i < evens.length; i++) {
            result[2 * i] = evens[i];
        }
        return result;
    }
}
