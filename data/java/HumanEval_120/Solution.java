import java.util.Arrays;

public class Solution {

    /**
     * Returns the {@code k} largest numbers of an array, sorted in ascending order.
     * Duplicates are kept, and the input array is not modified.
     *
     * <p>Examples:
     * <pre>{@code
     * maximum(new long[] {-3, -4, 5}, 3)               // returns {-4, -3, 5}
     * maximum(new long[] {4, -4, 4}, 2)                // returns {4, 4}
     * maximum(new long[] {-3, 2, 1, 2, -1, -2, 1}, 1)  // returns {2}
     * }</pre>
     *
     * <p>Notes:
     * <ul>
     *   <li>The length of the array is in the range [1, 1000].</li>
     *   <li>The elements of the array are in the range [-1000, 1000].</li>
     *   <li>{@code 0 <= k <= arr.length}</li>
     * </ul>
     *
     * @param arr the array of integers
     * @param k the number of elements to return
     * @return a new array of length {@code k} with the {@code k} largest numbers of
     *     {@code arr}, in ascending order
     */
    public static long[] maximum(long[] arr, int k) {
        long[] sorted = arr.clone();
        Arrays.sort(sorted);
        return Arrays.copyOfRange(sorted, sorted.length - k, sorted.length);
    }
}
