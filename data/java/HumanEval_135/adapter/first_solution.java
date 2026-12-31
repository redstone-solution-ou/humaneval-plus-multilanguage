public class Solution {

    /**
     * Returns the largest index of an element which is not greater than or equal to
     * the element immediately preceding it. If no such element exists, returns -1.
     * The given array will not contain duplicate values.
     *
     * <p>Examples:
     * <pre>{@code
     * canArrange(new double[] {1, 2, 4, 3, 5}) == 3
     * canArrange(new double[] {1, 2, 3}) == -1
     * }</pre>
     *
     * @param arr the array to examine, without duplicate values
     * @return the largest such index (0-based), or -1 if there is none
     */
    public static long canArrange(double[] arr) {
        for (int i = arr.length - 1; i > 0; i--) {
            if (arr[i] < arr[i - 1]) {
                return i;
            }
        }
        return -1;
    }
}
