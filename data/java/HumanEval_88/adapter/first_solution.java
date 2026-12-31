import java.util.Arrays;

public class Solution {

    /**
     * Given an array of non-negative integers, returns a sorted copy of the array.
     *
     * <p>The copy is sorted in ascending order if the sum of the first element and the last
     * element is odd, or in descending order if that sum is even.
     *
     * <p>Note: the given array must not be modified.
     *
     * <p>Examples:
     * <pre>{@code
     * sortArray(new long[] {}) => {}
     * sortArray(new long[] {5}) => {5}
     * sortArray(new long[] {2, 4, 3, 0, 1, 5}) => {0, 1, 2, 3, 4, 5}
     * sortArray(new long[] {2, 4, 3, 0, 1, 5, 6}) => {6, 5, 4, 3, 2, 1, 0}
     * }</pre>
     *
     * @param array the non-negative integers to sort, possibly empty
     * @return a new array with the same elements in the required order
     */
    public static long[] sortArray(long[] array) {
        long[] sorted = Arrays.copyOf(array, array.length);
        if (sorted.length == 0) {
            return sorted;
        }
        // The lowest bit of the xor is the parity of the sum, without any overflow.
        boolean oddSum = ((array[0] ^ array[array.length - 1]) & 1L) == 1L;
        Arrays.sort(sorted);
        if (!oddSum) {
            reverse(sorted);
        }
        return sorted;
    }

    private static void reverse(long[] values) {
        for (int i = 0, j = values.length - 1; i < j; i++, j--) {
            long tmp = values[i];
            values[i] = values[j];
            values[j] = tmp;
        }
    }
}
