public class Solution {

    /**
     * Given a non-empty array of integers {@code arr} and an integer {@code k}, returns
     * the sum of the elements with at most two digits from the first {@code k} elements
     * of {@code arr}. The minus sign of a negative number does not count as a digit.
     *
     * <p>Example:
     * <pre>{@code
     * addElements(new long[] {111, 21, 3, 4000, 5, 6, 7, 8, 9}, 4) // returns 24, the sum of 21 + 3
     * }</pre>
     *
     * <p>Constraints:
     * <ol>
     *   <li>{@code 1 <= arr.length <= 100}</li>
     *   <li>{@code 1 <= k <= arr.length}</li>
     * </ol>
     *
     * @param arr a non-empty array of integers
     * @param k the number of leading elements to consider
     * @return the sum of the elements with at most two digits among the first {@code k} elements
     */
    public static long addElements(long[] arr, long k) {
        long sum = 0;
        for (int i = 0; i < arr.length && i < k; i++) {
            if (arr[i] >= -99 && arr[i] <= 99) {
                sum += arr[i];
            }
        }
        return sum;
    }
}
