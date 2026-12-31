public class Solution {

    /**
     * Given an array representing a branch of a tree that has non-negative integer nodes,
     * your task is to pluck one of the nodes and return it.
     * The plucked node should be the node with the smallest even value.
     * If multiple nodes with the same smallest even value are found, return the node that
     * has the smallest index.
     *
     * <p>The plucked node should be returned in an array, {@code [smallestValue, itsIndex]}.
     * If there are no even values or the given array is empty, return an empty array.
     *
     * <p>Example 1:
     * <pre>{@code
     * pluck(new long[] {4, 2, 3}) returns [2, 1]
     * }</pre>
     * Explanation: 2 has the smallest even value, and 2 has the smallest index.
     *
     * <p>Example 2:
     * <pre>{@code
     * pluck(new long[] {1, 2, 3}) returns [2, 1]
     * }</pre>
     * Explanation: 2 has the smallest even value, and 2 has the smallest index.
     *
     * <p>Example 3:
     * <pre>{@code
     * pluck(new long[] {}) returns []
     * }</pre>
     *
     * <p>Example 4:
     * <pre>{@code
     * pluck(new long[] {5, 0, 3, 0, 4, 2}) returns [0, 1]
     * }</pre>
     * Explanation: 0 is the smallest value, but there are two zeros, so we choose the first
     * zero, which has the smallest index.
     *
     * <p>Constraints:
     * <ul>
     *   <li>{@code 0 <= arr.length <= 10000}
     *   <li>{@code 0 <= arr[i]}
     * </ul>
     *
     * @param arr the values of the nodes
     * @return the smallest even value and its index, or an empty array if there is no even value
     */
    public static long[] pluck(long[] arr) {
        int best = -1;
        for (int i = 0; i < arr.length; i++) {
            if (arr[i] % 2 == 0 && (best < 0 || arr[i] < arr[best])) {
                best = i;
            }
        }
        return best < 0 ? new long[0] : new long[] {arr[best], best};
    }
}
