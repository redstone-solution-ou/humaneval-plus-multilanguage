public class Solution {
    /**
     * Returns the minimum number of elements of {@code arr} that need to be changed
     * to make the array palindromic. A palindromic array is an array that reads the
     * same backwards and forwards. In one change, you can change one element to any
     * other element.
     *
     * <p>For example:
     * <pre>{@code
     * smallestChange(new long[] {1, 2, 3, 5, 4, 7, 9, 6}) == 4
     * smallestChange(new long[] {1, 2, 3, 4, 3, 2, 2}) == 1
     * smallestChange(new long[] {1, 2, 3, 2, 1}) == 0
     * }</pre>
     *
     * @param arr the array of integers
     * @return the minimum number of changes that make the array palindromic
     */
    public static long smallestChange(long[] arr) {
        long changes = 0;
        for (int i = 0, j = arr.length - 1; i < j; i++, j--) {
            if (arr[i] != arr[j]) {
                changes++;
            }
        }
        return changes;
    }
}
