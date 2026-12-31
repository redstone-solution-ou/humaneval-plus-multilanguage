import java.util.Arrays;
import java.util.Comparator;

public class Solution {

    /**
     * Sorts an array of integers in ascending order of the number of ones in
     * their binary representation. Integers with the same number of ones are
     * sorted in ascending order of their decimal value.
     *
     * <p>For a negative integer, count the ones in the binary representation of
     * its absolute value: for example, -5 has two ones, as 5 is 101 in binary.
     *
     * <p>Examples:
     * <pre>{@code
     * sortArray(new long[] {1, 5, 2, 3, 4})      // returns {1, 2, 4, 3, 5}
     * sortArray(new long[] {-2, -3, -4, -5, -6}) // returns {-4, -2, -6, -5, -3}
     * sortArray(new long[] {1, 0, 2, 3, 4})      // returns {0, 1, 2, 4, 3}
     * }</pre>
     *
     * @param arr the integers to sort; it may be empty, and it is not modified
     * @return a new array with the sorted integers
     */
    public static long[] sortArray(long[] arr) {
        Comparator<Long> byOnes = Comparator.comparingInt(x -> Long.bitCount(Math.abs(x)));
        return Arrays.stream(arr)
                .boxed()
                .sorted(byOnes.thenComparing(Comparator.naturalOrder()))
                .mapToLong(Long::longValue)
                .toArray();
    }
}
